Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CBB606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G7bjdLeX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i70+w1pw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bYfmX/du
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VouiFg1sL02MqiqDKqRyL+84S88kAkFCTv+0bp4SUEk=; b=G7bjdLeXARkpTwUHahsuuE2g7y
	1+slCT4WdTESLXzhhjUPrYX2uswH1tHv5dDszicII2ZtDSIgHdqWEhIt4lvs+MDLIfHL9jmmw1DVF
	7gEmRFl//+NbQcmLb3M4OMvfQ1mGUw5YGZ8Znqiq/fRU0aqWSGE4svUOCgRdavM3GWSbQnWX6bfFG
	kGaRYi8zxdft56amGAymDNYo0arD0F99wa4Z6oPoISpdXvHldUaeEg6Ac6syd0u28tV2x0yc5u0lU
	19ZEmPF501YEtg4WJNGjQfTPEpcMWb2jlMxkm744l5XIAdv45rG/VcSIYzE8MCYZSwcIrhlUDMGHM
	lZgaciEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVqv-00000003uqE-0DaR;
	Tue, 29 Dec 2026 11:58:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVqs-00000003upK-0QNh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:58:51 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkYeL3794504
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 11:58:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=VouiFg1sL02MqiqDKqRyL+84
	S88kAkFCTv+0bp4SUEk=; b=i70+w1pw3eyFY9HCCfl2Al65CsDtYZXPJyKDTpIy
	lS+ABqcT+I7uPiKTxV7eQRXRSqLPEdiVSlJBo+06ZgFb1L9vHnXCaRXFRJjmKMzD
	rAcTEy2XfOyksaliXxhzmuzuk1sRfoWHyl1L2A4FQsdhO0HkWNmpyC/gQD+5YHn6
	AyqIkMyK5tKY3VnpbryJmaFBLEK/xikrxm5FbeH3INEPm/7+0w3CsHalq0OJ4yAf
	Ci+TiB+gE8Y+1A2kboiBRC5FVy87x2KZ79tXIUG+OUesjvXrEOIo8/+KWsxMDsw7
	uZjpk6bn+7AJx5DQi+4H2K9oZEVTCT4RyK7HySR6+tvCMw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kp8phj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 11:58:48 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa9241cf0so4346095eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798545528; x=1799150328; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VouiFg1sL02MqiqDKqRyL+84S88kAkFCTv+0bp4SUEk=;
        b=bYfmX/duk7fT4zyxwdaS5ogtIvhUxAiHWoBMCOQCI+5VURqvHIIEbym8qrSU01GRuC
         ewHynIqmiDAyrBGYjVQ3W4ZkXKffqrJHvrWgzBxGA6BEloHhrX1HpHOKcWQNps2nhUyX
         xuyofCNPmhQnJzzf3GkrcVTDyBJCupcznCcflvELTPpfTqUsUY7Eo2SJerDUPJmEz3ni
         t63jqGZPS3zJ7dA6527yPv3hKgEDqM6nBPsgskMuOfph6bXkPqKcnf7OICGS37EDhXms
         YK56UQagPWCm3aiPzWBGGgUkQ2jYpAWRn7coNfquDmlbQfeMqJ0BmZTUdN3evCydfGRZ
         VACQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545528; x=1799150328;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VouiFg1sL02MqiqDKqRyL+84S88kAkFCTv+0bp4SUEk=;
        b=Sd8qU127kHT50QkvDxDOcGZ5bx5cGLCBp1j/ud1r6gKSlnn9H05/KkKz/hQsZGUrUd
         kMLYFX/KTDceFjnXxBOHfyEuob/yRHHPBgoKrQU8VZDiuOfPSBbmCZQG8nwjKlrh1awV
         INL6qcoovH4Kr5tclCCkRL1kRTP9NDhWzXk3uXKs4554Wcm/Bqz0mP5wV4nq25b1Ndkn
         AYYWslybkzwZIdYC/zJLt0kMJ7fqqUI+sB+AxN6/UOteJVW/fsSbo6sUVAkWvIbLkkBg
         oZG0SYJTEynLZ+oiUzeyKQbcSrH6qWBI+6IFId/839oqcHu2z2x1BDWs11WI5aOrFyGd
         aa9g==
X-Forwarded-Encrypted: i=1; AL+hErGFAT6kk4GslaCMj/ZPkDs2LzVfyjkQllMZ5vFAbG7llBAL5/Kfz0RPWNDV+MsE3Qi83I9zNEVV0jvHXt7F7GCO@lists.infradead.org
X-Gm-Message-State: AB4q+uEeT5mxHWHPzlfn2JmQFCFFxxXa6uMn8UZOITXYsr+1kPaG71nL
	Pv3wWyOKqFFF0Mc083vL5RConPMmV8WurtBi7GAwve6s9AdNMG/gmx1+bCNaGkgKiBwNV7aBqlh
	p6JHCtxKUxWpnIxt45W12OU66V1MX7KgWCAHDpBB1PDwJe84IpMxUDlSsUFsRvszgCdXFLhcVNI
	pHkw==
X-Gm-Gg: AZFdTZd262AVqZTOo5dBioPYEupHi8+WyMWG0umlhrokIfg7UCwSSXu707U8dst5Ij5
	TKagKpLk+YGCloSv4Y4qAP6LN0JHkkPvoqaUkEEP3ikbqUFo407GEFlu0qRPTGh4tS4+fQ9f9VV
	giJlqUOvhzJTemQuVMkPybGhubp5IpdHRGrmBynlyKZIQUHs360CCWY/6CqY1dEMf2MZT4i06Dn
	mNHGCECdwpIqVWo4RCDUMkLXTCGwyGL+oCf6Krp7z+TiNai2rK6FcLLEyuEXmUxrfQNomjZA3xB
	FxPi50XyvZCD8GI/OSOqMPyrLcxfrxT8vros5edfTrCGlcl35k7W+vTZ8Dnks8BJZRt00Ea5U5u
	BqMtR2s/+ODUjs7uPtoYdJW+AfwqsK8np22/atY9TNPejnGC9qV5+832hRC2hs2uEmes5dOb6pf
	mhZ3niXk6XF/ecNg13SPK9fjtc7A==
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr26510874eec.4.1798545527621;
        Tue, 29 Dec 2026 03:58:47 -0800 (PST)
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr26510844eec.4.1798545527008;
        Tue, 29 Dec 2026 03:58:47 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm57419010eec.11.2026.12.29.03.58.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:58:46 -0800 (PST)
Date: Tue, 29 Dec 2026 19:58:36 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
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
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 05/11] net: pcs: Add Qualcomm XPCS
 platform driver
Message-ID: <azOgbGneVJONmj09@QCOM-aGQu4IUr3Y>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-GUID: 2tA_iPATkCUvgu3e3BHV3iq9RES_ShSW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfXyUVLhEJ1sijk
 e7bg9N8PPTPj1IsgS0psWdhaQvY6WQZmx5/VuuRpDlyntWoRwqYdvkeN0ionz/qAkoBEsd+yF4O
 +U15LSJtGVbS29CPIwX8mhrbrQ6+ANY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfX6ErZ0E0ZezBz
 Baadd9EKc8XONikY24sa99cs/8hFDu9IgZjhffOKqTVUo1z5GcX9OEFEUybAPuz0BQ+dLyUQ3dZ
 C7AbIP+8hMXF8QMOmkNr5RYcXKD6J+nhIYiRlpGPN0fVjSyaTm5PPrVHd/6ni41uabMaYx38LKP
 qgc/3lwVjVZFF+2Agf9lLkNsBgtsIxBIRG79+4JjnU5YiUe/mWOj1vW3s/Taj0L3qnRNI9d8zIh
 BwWbLda1MG9oWpR5Y+chnzQzIZYgtR2O+B49xANzTjITbE0wEdA3cIDTP9wSnKS+UfjaiMRA1lp
 71W7KFB9v+7PJueY8srhJYAsPQPs7fdF/FU8BbAGfVElEpz707lHFzSIX3XLE+d/6i0Z6osM8Cn
 biiR/eeM8DbZ5rK8z/2Y6KRmBLjugn6b1yzeyk4LJcgSM/Nh4PaiWmKDVKBfi6mIezFaBJ+1iW0
 8oyWdGaov5kfVnIqtHw==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b33a078 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=46VV1S9gDMnkbAuyjesA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 2tA_iPATkCUvgu3e3BHV3iq9RES_ShSW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290047
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_035850_250824_C08FE7EB 
X-CRM114-Status: GOOD (  29.23  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:49:51PM +0530, Mohd Ayaan Anwar wrote:
> Add support for the Qualcomm XPCS driver that accesses memory-mapped PCS
> registers through a virtual MDIO bus. It has a very specific translation
> mechanism to convert MDIO read/writes to the actual MMIO location.
> Additionally, ensure that the accesses don't cross the 0x5100 size
> aperture.
> 
> The list of implemented registers in this IP is added as a comment to
> make reviewing it easier.
> 
> The XPCS provider owns its CSR clock and keeps the optional eee clock
> enabled for the provider lifetime.
> 
> While the IP supports additional modes such as 10GBASE-R, 5GBASE-R and
> even SGMII, the current implementation only advertises support for
> USXGMII. Since it supports USXGMII with CL37 AN, it sets the platform
> flag to select it. Support for additional modes is deferred until they
> can be tested on actual hardware.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Hi Ayaan,

With this series applied, my Nord RRD board resets during boot in roughly
half of the boots. There is no oops or other kernel message; the board
just stops and XBL comes back with a reset. The point where the serial
log stops varies from boot to boot.

Setup:
 - Nord RRD (IQ10 RRD), booting at EL2 with OP-TEE, U-Boot on UFS and
   GRUB + Debian Trixie on NVMe
 - next-20261221 + Nord patches, with v2 of this series
 - The same setup boots reliably with v1 of the series

What makes the reset go away:
 - modprobe.blacklist=pcs_xpcs_qcom
 - modprobe.blacklist=dwmac_qcom_ethqos (pcs_xpcs_qcom still probes)
 - keeping the XPCS runtime-active, i.e. never gating the CSR clock:

--- a/drivers/net/pcs/pcs-xpcs-qcom.c
+++ b/drivers/net/pcs/pcs-xpcs-qcom.c
@@ -311,7 +311,7 @@
                return ret;
        }

-       pm_runtime_idle(dev);
+       pm_runtime_get_noresume(dev);   /* debug: never gate the CSR clock */
        return 0;

 err_clk:

What does not help:
 - dropping the "eee" clock from the xpcs0/xpcs1 nodes
 - disabling ethernet1/xpcs1, i.e. running a single instance
 - removing dev_pm_genpd_rpm_always_on(dev, true) from probe

With some debug prints added (__clk_is_enabled() on the CSR clock after
clk_disable_unprepare() in qcom_xpcs_runtime_suspend()), a good boot
shows:

  [16.261689] 1a14000.xpcs rpm_suspend: csr_clk still ON
  [16.262115] 1a94000.xpcs rpm_suspend: csr_clk OFF
  [17.479797] 1a94000.xpcs rpm_resume
  [17.480510] 1a94000.xpcs R 0x0008
  [17.481231] 1a94000.xpcs R 0x000c
  ...

So right after pcs_xpcs_qcom probes, SE_GCC_EMAC1_CNOC_APB_CLK is really
turned off for about 1.2 s: the XPCS drops its reference, and ethqos1 is
not holding "pclk" at that point. ethqos probes from the initramfs at
~1.5 s and defers, because pcs_xpcs_qcom is not in the initramfs and is
only loaded from the rootfs later. Once both are bound, the clock's
enable count is 2 (pclk + XPCS) and stays non-zero.

My guess is that something accesses the EMAC APB space while that clock
is gated, and that it only hits on boots where the timing lines up. I
have not identified the access, though; the serial console does not get
far enough on the failing boots. As far as I can see, v1 started the
device runtime-suspended and never toggled the CSR clock before a MAC
was using the PCS, so it would not open this window at probe time.

A related point: as Sashiko noted, xpcs_create_fwnode() creates no device
link and fw_devlink does not follow pcs-handle, so nothing orders
qcom-xpcs against qcom-ethqos at probe or in runtime PM.

Could you check whether any MAC, wrapper or SerDes path touches the EMAC
APB space without holding pclk? Until that access is found, it would
help if the XPCS did not turn the CSR clock off before a MAC holds it,
e.g. by not enabling it at probe the way v1 did. I am carrying the change
above locally for now and can test patches on RRD.

Shawn

