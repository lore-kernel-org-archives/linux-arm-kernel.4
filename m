Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385D1606AB6A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2zgwOmec;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQcW86TX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cWKwYE+X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ypUGd0rikbsXB+8zAwiK2Z/Fsqfwuy65xHQVhJvMoIw=; b=2zgwOmecmkySULM8UwSTNgLxPP
	pElpInuRAVLFkZPdSGSZtj1sUIaMjGwvtXQMAbLHJn6gFU47o5EBg9HyOjzb1icULICfoTAjDdbpp
	ipwPHOmdrJK9dBVCG/EWnKWYg0OWYLcHtdTzRUWqJh9LG3RNAz1NagNZB9/MUbY2D7Ea+w7arlcpg
	KuU7OmM+n7XY55iQtbDa0cgw+YlveF0xm7p9ejeU740JRIon4fpbGej/CxMUSmSCCQ7RBXR/NXTeE
	MbGNyO/5M0PoQSdcUH2j0DB9T7HWmHMGpkJZFnSLiygKWis1IlvW2vjyafjRWwGnM6TC5RZyKHn8c
	F+8WD28g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Lj-00000007sZm-0XC2;
	Mon, 14 Dec 2026 14:48:23 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Lf-00000007sXr-0rjt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:48:20 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjsM82324252
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:48:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ypUGd0rikbsXB+8zAwiK2Z/F
	sqfwuy65xHQVhJvMoIw=; b=HQcW86TXvo9P/EXoQhvxO1HlL9R83UVOxZoV5SOT
	nLZ2nwTzzc2oiX1GMml3Ui74FtKxgRSq/0YKVQOUSZ1u1tfvCI27YL61du2txWOP
	eWpgsx1iAyw7mlTQ0uk93iB4I1t27rRi8RFXpUjBua7lobJstAeOfpBG2EdTofuH
	n2m8lL9ltRELz90+ka82PQJ/MPnBR/CXPegZGb6vVZlobSeU9I6CPEnAIWV166e8
	UYpDeXcBh+NYvL9pLgdzz/0W54il3lnzZnnbQPF0nMHbBVAKw03TzGso2nSTpTn/
	kjgG04Tk91XnJ1ZCa0qeLYQ+3IxTrR3wBn6Q7XP7kBMmiQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1ewx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:48:17 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso4073639b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259697; x=1797864497; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ypUGd0rikbsXB+8zAwiK2Z/Fsqfwuy65xHQVhJvMoIw=;
        b=cWKwYE+XjOQv1iWmMjmWGfqLlppAXcq6XBKKpr5TotACatvtVwCODZ9PlRXqJDOibN
         Yx9rEPkLyLoq587/rFsXbc7wSo/iHGlM3RvXVNfxF+OfQdFmavNZgpS0NU6i8kzeMSBU
         ykVGHrWNb708j4U/3TScUQCx/p7G1Rr1IFWwG8fKNGbnqNAtShkj49lo3vofGk/xooPL
         SfEMXu7AskFl9MeWS6tb68fY2dpQpkY7s8YNo6MECMASTbUpOQXNmnKgHP715a37QPbr
         uKT2X2WaGNKCRjFoWsQyHF15b+fhXtWlSHAZls8E3l9gdbqJdsrITr5r5XNYxIIHbBAH
         tDtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259697; x=1797864497;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypUGd0rikbsXB+8zAwiK2Z/Fsqfwuy65xHQVhJvMoIw=;
        b=sEqGI1m4YscvCsGRZ7S0Uc8tGhh7p/6wvu8j7jdV8oysnH2qTnDrmFn6I0CoNdRMxe
         hBHAPqhXrL+cRLoxltn5QMgzoB/tvYf4NRrzg0tK295McZW71/WFPwNSlVIoWDieTg5O
         xXgbKebzC+bhCdqvq4wiQf1cN+29VVNq01s/EYA80fqc38QLXQG6l2BNqcFBT5StOWby
         2xO6rxAhrjr4biFMdnLoLcns6iEr2XS+AOg0RVYg/UUomZzMldSrSGTpisQKnUekf13Q
         r7aANkmL+eUl4wNt+Z6NRbaPFeVhKabIG/89WeiimJMhzOTyw2cH760ePQvuEGH8sn4K
         xeWA==
X-Forwarded-Encrypted: i=1; AL+hErH3qbaly97552NxPwnROoYWGsOvmd+z7W/TlFsk4nDnI2Rb91S7SycXSWlVZqso94bI15LVRWLEe7eETSpIALAQ@lists.infradead.org
X-Gm-Message-State: AB4q+uFX5sfF4Aqpl1WpEB8E1X2DDY7YDBDANE9blB8SOA/WS+d1RQJp
	9XZjI0DDVU403WXZhXzGFasoABcWRZMWqYzEAWByqTy1CdzmMaxTN7VVfc6f+maXf1BrdfAsusu
	R+wbToYDfiLRtRfxh5wD1KBWUsxjeTdul7LkmVmKH5gLtmlJ9gTigKl7dn9pVzIrzvD/sXuEMra
	VNXQ==
X-Gm-Gg: AZFdTZdKcP33pYN6so/vOtJ81NLuY7HYZjbZ8JftvIk5NlLYoPhYoimWueo+TZoKGCZ
	o47PROa5t3N72EOYEuwaHzVGbMUB96rCXr68/iv1sVgPYwS5iubwBzwEiHt440bIX/b+SU1E7wq
	66bLDhkgSfoqLVZfLE3kdzTdQZ8GkPSVZLxhvH5ZXOzX+/9nciL2Gd5ZoHWW5tGXjXedsaQq9jV
	IE/713jpkjSI4yXA651W5/E0uU8UxUBIAgPm5EmX0oFJGnXV1G3+l6H69gQBY13aEW0p03auAZP
	Gu7oXG+2hjTMbYVEop8rwuvwA8smslGGWpJX/+iSCuz9TtOkzMlWVKeGpAHKWqSbzXakIpKq8i4
	T6/H0+yTtehpgR5Joayp9pq0tCyYZyV23bOFGRxFkHazDnkOUC4rr1qWAONofvcI=
X-Received: by 2002:a05:6a00:1301:b0:8e9:3df2:d542 with SMTP id d2e1a72fcca58-8e9e9fe7a60mr5212468b3a.14.1797259697151;
        Mon, 14 Dec 2026 06:48:17 -0800 (PST)
X-Received: by 2002:a05:6a00:1301:b0:8e9:3df2:d542 with SMTP id d2e1a72fcca58-8e9e9fe7a60mr5212404b3a.14.1797259696472;
        Mon, 14 Dec 2026 06:48:16 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4564a883sm3845732b3a.47.2026.12.14.06.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:48:16 -0800 (PST)
Date: Mon, 14 Dec 2026 20:18:06 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v4 03/10] dt-bindings: net: qcom,ethqos: add
 qcom,shikra-ethqos compatible
Message-ID: <ayABprw8u0XkM2rf@oss.qualcomm.com>
References: <20261117-shikra_ethernet-v4-0-c41902e5f2fa@oss.qualcomm.com>
 <20261117-shikra_ethernet-v4-3-c41902e5f2fa@oss.qualcomm.com>
 <20261118190745.GA198891-robh@kernel.org>
 <awLTl77S5Pj0Maok@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awLTl77S5Pj0Maok@oss.qualcomm.com>
X-Proofpoint-GUID: ax_g0r9KHQ_L8l6GbKHS9blConKJr0gv
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b2001b1 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=zJRZ7n9hHp0yZA7PVPgA:9 a=CjuIK1q_8ugA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: ax_g0r9KHQ_L8l6GbKHS9blConKJr0gv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX7K11oPOchOal
 qtmg38QzQWsDDVBcRD5b1t1nw2tBQ3TdwHeOBUuhmd/7b+CMOq32HHYTv4ts4ZX/+mTm+AtVIZ3
 Z9AubyYawaQmQccilVhektQdq6IUTUMYrHWofHeRe7+oupuFsx/nOw9NMAOBZQLPQdlJB5d5y/8
 FWLQyDsI393RGRM/eFZp2uY2iyMzChmZiZh0LL9HUNQVoN/oVK2dsOn9M8Vj7Yg47bq/V73cFlc
 +B93p5G7zr6GfPq0QsEBVH4v1en8Rn28XKwAniq+nW4hWC3eWRsX0hKEg8sS963Xy3LYhgVec/e
 CuijsZ8vbjWm4GnpVoP4nz9HtPdXF/zHlkQ6b+dnhE5KDpifckY0Cuop62coHfCcuAJa5MSm0n9
 0qpHyy3NcxoYy5YfuxPIwwMWO5cfdh0OoWokp9nSBh2GnOiEUYfPtit7ss+WFybmfDN18ZEjiYF
 CU98jtvWun6vgKGSnjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX5KKN1RzI1TAe
 QykG7stzp17zGjnDOJ8JspickK9/eMv8mQgKZ3lKJMiVSTvxFC25yeS0tTIYb8Gw6R4EuGSN5q8
 bcbI11qiljzX5lHUiwSmjrUnsguip0c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_064819_266158_3B9F3560 
X-CRM114-Status: GOOD (  30.95  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 22, 2026 at 05:06:01PM +0530, Mohd Ayaan Anwar wrote:
> On Wed, Nov 18, 2026 at 01:07:45PM -0600, Rob Herring wrote:
> > On Tue, Nov 17, 2026 at 02:15:23PM +0530, Mohd Ayaan Anwar wrote:
> > > Shikra's EMAC requires two additional clocks for NOC interconnect
> > > access (axi-noc, pcie-tile-axi-noc) beyond the standard four, and an
> > > OPP table with required-opps to vote VDD_CX to SVS when the NOC clocks
> > > are enabled.
> > > 
> > > Add qcom,shikra-ethqos to the compatible enum and use an if/else
> > > block to constrain Shikra to exactly six clocks and require
> > > operating-points-v2 and power-domains, while leaving existing
> > > compatibles unchanged.
> > > 
> > > Add the relevant compatible to the binding document for snps,dwmac as
> > > well.
> > > 
> > > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> > > ---
> > > v4: moved operating-points description to the top-level, and added
> > > power-domains as a required property for Shikra.
> > > ---
> > >  .../devicetree/bindings/net/qcom,ethqos.yaml       | 54 ++++++++++++++++++++--
> > >  .../devicetree/bindings/net/snps,dwmac.yaml        |  2 +
> > >  2 files changed, 52 insertions(+), 4 deletions(-)
> > > 
> > > diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> > > index ef520f810577..6bd4bded650a 100644
> > > --- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> > > +++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> > > @@ -14,9 +14,6 @@ description:
> > >    dwmmac based Qualcomm ethernet devices which support Gigabit
> > >    ethernet (version v2.3.0 and onwards).
> > >  
> > > -allOf:
> > > -  - $ref: snps,dwmac.yaml#
> > > -
> > >  properties:
> > >    compatible:
> > >      oneOf:
> > > @@ -32,6 +29,7 @@ properties:
> > >            - qcom,qcs404-ethqos
> > >            - qcom,sa8775p-ethqos
> > >            - qcom,sc8280xp-ethqos
> > > +          - qcom,shikra-ethqos
> > >            - qcom,sm8150-ethqos
> > >  
> > >    reg:
> > > @@ -57,9 +55,11 @@ properties:
> > >        - const: sfty
> > >  
> > >    clocks:
> > > -    maxItems: 4
> > > +    minItems: 4
> > > +    maxItems: 6
> > >  
> > >    clock-names:
> > > +    minItems: 4
> > >      items:
> > >        - const: stmmaceth
> > >        - const: pclk
> > > @@ -67,6 +67,8 @@ properties:
> > >        - enum:
> > >            - rgmii
> > >            - phyaux
> > > +      - const: axi-noc
> > > +      - const: pcie-tile-axi-noc
> > 
> > These sound like inter-connect clocks. Shouldn't they be controlled by 
> > a interconnect driver?
> 
> On other platforms, yes, the EMAC AXI clock is only a gate, and the
> interconnect provider scales its rate along with the NoC.
> 
> However, on Shikra, the EMAC AXI path is fed by a dedicated GCC RCG:
> 
>   gcc_emac0_axi_clk_src (RCG)
>     +- gcc_emac0_axi_clk              "stmmaceth"
>     +- gcc_emac0_axi_sys_noc_clk      "axi-noc"
>     +- gcc_pcie_tile_axi_sys_noc_clk  "pcie-tile-axi-noc"
> 
> This RCG is outside the Shikra interconnect provider's control.
> EMAC DMA does not work unless all three clocks stay enabled, so the
> EMAC has to hold them and also scale their frequency for the line rate.
> 
> I am hoping that I understood your question correctly, please let me
> know if you were asking something else.
> 

I will send out a new version with this explanation in the commit
message shortly (along with the other suggested changes), hope that is
fine.

	Ayaan

