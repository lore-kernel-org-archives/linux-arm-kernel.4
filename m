Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DA4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rHDiILXd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5p13o46;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XwezwpLU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=; b=rHDiILXdKkaVbJhIQP6zMN15BI
	PqvVI3jghbeGx/GSed9upVvVVUNa/kLcS34xHvpn2/ajh3TQujxRTERpaF4NaTaWpUaj8s1cRlMEq
	f35xJ1EOsQ/b0fGmIrRQ7KnOtWlLIcV/INPXlFBC7W2iMShhlYhKYGtSyRc6BkVueyHk2b0hntOZq
	RsyBFdqizFhNpZ3kuI+XShrvN/SOJM69iPJD6kCGMuPbF3QDKFvEgns841ngKJ3SzU+g4K3J+D1dK
	up2+pSITZccsUznnkAtSrs1sInjS/+8YbMal6JSXPvhdW74fsDcBWx85LLzfQJSnpHI1jRV3kqsIh
	FCdNWAOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz5N-0000000AfGV-2vJH;
	Tue, 22 Dec 2026 12:35:21 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz59-0000000Af91-3Ory
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:35:17 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BJMh3259913
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:35:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PlPoQK3/zZZqUZwDtuS/i10A
	Z8dIgTWa6HRLuCU+Cn8=; b=R5p13o46B4vna9JWvbs6z4HxvT8Py7fDr7a16AXR
	eBtOKLGovj3HTJjWfnDgnHHmf634vuzSel5K8IyMamncPJht+IVd6jGRVOnUNPhQ
	5T8lsK1ZZWBWjQvlJwE1RpMJSXz/7OUx7f8T435lsAWyVZwSHNnA5+xyF496AhJz
	rj1jEVSRX7tCCge40AN2zMiXEQkHI3mCEI2GRvMTLLU+IZIk6z02KcBpaDvT6h08
	jTYSAkm6YesubSoNomu5aMKnCYYmAyf9lVJxB465jTnYABXux662zCGg97GAWUAE
	hMA1GQVWmWbYUkVLrHm/Exhy0mZSOeyGiXFkLWeoLGTZAw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbugarys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:35:06 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so813853eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797942906; x=1798547706; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
        b=XwezwpLUgRbdW5fJ7zp+BNv+5rTNSINUcNV20P9ejXyGLDbVGa4BN4tshA0clw+E+J
         7TpsQX7BD5Yh76tq/FKefVsKyfhnmog/smB4yuE74ZTKyJso25tDVRGRP24nXVpbAR1J
         cRMkrUhTdYWZ7Nij2Fdz6B3sruNDQj9RPcpQ2qPUz5rFyYLDGRxVSHlAQgA+iNUL3iBK
         jPKGFx1butMSdpiBlpbJVteXbgNmuTjY0FTYpuOQj+ECYam3yxgd32e4xtJUvCd7Cnhz
         CWKPsCt7Z/Kw0IRkI1OWH75pMMVqtIW6lZPsNvD/vpkd+LIqjZSNeRMlJAwF0k54tW8U
         zyHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942906; x=1798547706;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
        b=CmTtiwuwb8K+dlKVPNW0iPG0g5HZyU6LIu7mWa+KLDZmpY2JyiaegANZkw/i36gZyu
         pDGL9wIod4ri0c1l3+ouq+AxWBehTPwnNcEjnMViOu+fE7u/x7rGzUeBYm/mIVJyuPdX
         blQvtsN1pHbQ/FMcbp5FfecbCNLMFC/0UzIhemNYj+abes2RelpY83c7cBi9xwiFcFwj
         6vygZkDDGHvz3JCOK9RcnMQopESd2pVpugNa580bwJkQwmeuw0VSS1fod+lPkL77gqfI
         RFD2v00F5QZEkAH9w41sMJw2XkGv/PoxoXmG1BQVgkN0gP19IWuvI3wJk/OsTB/QN2dP
         z0gQ==
X-Forwarded-Encrypted: i=1; AL+hErHSqROLnBhEwMWhYIzWmedMoJBLmRifzx36D96LNkm8MFPJCCVIckwgSvCLXmBMDAcVcSob7upZfg8e+0vZYlCQ@lists.infradead.org
X-Gm-Message-State: AB4q+uGMWnYI94YTar2Tcgyl+u9uL54CjthZVVhhwCjzcV7uusAyvC9k
	+5FjbqjELgMcbOYbEjRinkBzI8RSrRq0E65bO8enIAcpLZtRhTt+vze1BwoT3I0zDmBRD4hwGiy
	JnOGWyfA3u6bn4QHCX9BoR7qgqwyNbkNKREph38Yz58qI1DnmmRI+c1zGB6nPwmh96g5PVVKAl2
	ViEA==
X-Gm-Gg: AZFdTZcKAqZOJ1OF8GhuEF68vyHh4V0cXlua1yMmKhN8mVzXKTenXqz4dCc5Gm0xFNK
	nHoj3R1aIfc2c6BSCTJm6iRl3PhiQgO1wWpht7FwmGTgULBkvgY2o3akaXTNcLscd3UuhAGNftk
	iNjey6pvY+5/h1/VKBm3uo2ctpy7MsKAfgATAYOhcIWVpgek7PFNuMrX4B3o1YTPV+r8ekvTluC
	H5PjjnRNL7X9G5XtHkykXe5KaC8cMOMBA2un484HKe9jntm2zWSLhjsBXMd9JjG6PEcDfNqQllE
	YpgOMBbRPPwd5H2cCqQM/JPqt1a/GH1hdE8JmPvyc9bWJdtPNBRbFqQUWG82UscfwwmH02ZgX6j
	wcozwFQfs0vymm3RyQGzbVKEQC+AXA+qQ6/gxdzMkiD9nfE1o7mC4YIwXzh13CCGKEyEurro2bP
	xhjcRnAgKByHWXtidVpTwcz4Kr5A==
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr3580236eec.2.1797942905563;
        Tue, 22 Dec 2026 04:35:05 -0800 (PST)
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr3580155eec.2.1797942904910;
        Tue, 22 Dec 2026 04:35:04 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm33149700eec.14.2026.12.22.04.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:35:04 -0800 (PST)
Date: Tue, 22 Dec 2026 20:34:54 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
Subject: Re: [PATCH RFC net-next 9/9] net: stmmac: qcom-ethqos: add Qualcomm
 Nord support
Message-ID: <aypubs34IxORgQzC@QCOM-aGQu4IUr3Y>
References: <20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com>
 <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
 <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
X-Proofpoint-GUID: hUpCRG-qaJfG3cb_ycctNnBWDZUihnzA
X-Proofpoint-ORIG-GUID: hUpCRG-qaJfG3cb_ycctNnBWDZUihnzA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX2gvK6MluTxUb
 TWzVP4Cp6DoYR8y+LvXPg1/5Biy6FPeSgaz7BON9vMnyZjKRmbdpG4x11AfMbW8CNlwKtNCjnsC
 0qUkJStNCAVr9MJsPHoSkIhnJs2rS4U=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a6e7a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Bd-a4zKhCxC42M69MgAA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX3VIwLWYa6dUR
 xiqlYWUa8QfiqQVPjk49vM0/3l7gXBqW49X4S7hCAKXF16d3pn6MGVTAYuCQUKpzDcwVy95TETr
 5JiB0YjJH6xU7iFUhZjt5JKpkl5Q4VOVzcWIbiqM1wTovq7q41SBi6LslmlAoGfdJjmwWCk+ezJ
 lPFS6SmYfH9aK657/mrsHDsvLCTRsG3H5nE+iW1FL7n5tIPJft+cNf3B/ZoGfCBg0/F0+svMzEg
 AkkYdtWJEPBDmJQi8vlqAj9F+xoVl1PeyHKccqckcxWJmEtiiCrqM0Pm0MTeZxbclVcWR8q+hLj
 nnAks4VvG7t5XcIhDaYrlFFcvGmdZryrDm2aWhz0x/J++t2YU6TPA6kiz4wjS70o0eetFXLsSM1
 VCVSIOtzNqGAnxCMTpg00k8WUPh5B3IFlpD/jNoMYuqtOYeRkvviaNctNmvEcpt+ShWY5vR+81b
 RRcnkbXVIwicHKra5ag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043507_880463_DE036EC5 
X-CRM114-Status: GOOD (  20.67  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 07:36:35PM +0800, Shawn Guo wrote:
> On Wed, Sep 23, 2026 at 06:37:35AM +0530, Mohd Ayaan Anwar wrote:
> > Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> > DesignWare 25GMAC IP.
> > 
> > The Nord integration uses platform-specific MTL queue, DMA channel and
> > timestamp register addresses. It also requires wrapper programming for
> > USXGMII operation and an EEE clock vote for PCS link-up.
> > 
> > Add the Nord platform data, select the DW25GMAC core, describe its
> > register layout and configure the ETHQOS wrapper for USXGMII. Also add
> > the platform-specific loopback control needed while the MAC is being
> > initialized.
> > 
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> 
> Hi Ayaan,
> 
> I've been testing this series on nord-rrd, where eth is an AQR113C
> connected over USXGMII with in-band (Clause 37) signalling. That
> exercises EEE, and I'm seeing a problem there.
> 
> Once the AQR113C negotiates EEE with a 1000BASE-T link partner, the
> XPCS receive path breaks:

Before 184ee52965c3 ("net: phy: aquantia: add get_features() for
AQR113C"), the AQR113C reported no EEE abilities at all, so EEE was
never negotiated on nord-rrd. That commit makes it work, which is what
exposes the problem.

Shawn

