<!-- Timothy Lebo -->
<xsl:transform version="2.0" 
               xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
               xmlns:x="http://www.w3.org/1999/xhtml">
<xsl:output method="text"/>

<xsl:template match="/">
   <xsl:apply-templates select="//*[@class='codeexample']"/>
</xsl:template>

<xsl:template match="*[@class='codeexample']">
   <xsl:variable name="section">
      <xsl:for-each select="ancestor::x:div[contains(@class,'section')]">
         <!-- e.g. 5.2.1 -> '..' -->
         <xsl:sort select="string-length(replace(descendant::x:span[@class='secno'][1]/text(),'[^\.]',''))" order="descending"/>
         <!-- e.g. 6.2 over 6. -->
         <xsl:sort select="string-length(descendant::x:span[@class='secno'][1])" order="descending"/> 
         <xsl:if test="position() = 1">
            <number><xsl:value-of select="replace(descendant::x:span[@class='secno'][1],'\. *$','')"/></number>
            <title><xsl:value-of select="normalize-space(descendant::x:span[@class='secno'][1]/following-sibling::text()[1])"/></title>
         </xsl:if>
      </xsl:for-each>
   </xsl:variable>

   <xsl:variable name="filename" select="concat('generated/codeexamples/eg-',
                                                if (position() le 9) then '0' else '',position(),'-',
                                                $section/number,'-',
                                                replace(lower-case($section/title),' ','-'),
                                                '.txt')"/>
   <xsl:value-of select="concat(position(),' ',local-name(.),' ',@class,' ',$section/number,' ',$section/title,$NL,'--',$NL)"/>
   <xsl:apply-templates select="." mode="text"/>
   <xsl:result-document href="{$filename}">
      <xsl:apply-templates select="." mode="text"/>
   </xsl:result-document>
   <xsl:value-of select="concat('--',$NL,$NL)"/>
</xsl:template>

<xsl:template match="@*|node()" mode="text">
  <xsl:copy>
		<xsl:copy-of select="@*"/>	
	  <xsl:apply-templates/>
  </xsl:copy>
</xsl:template>

<xsl:variable name="NL">
<xsl:text>
</xsl:text>
</xsl:variable>

</xsl:transform>
