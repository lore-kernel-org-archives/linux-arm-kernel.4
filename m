Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511B0606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qIgMTJnc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a4INce/5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSIsBA9k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=; b=qIgMTJncCxA4dt
	hwpQ+stcbvS3Jk5sAxlgowqWWjmpEROKQTmKLdSC9PaqdyvCvui6QqG7r3XdhUhhL7C4Blay0Pyjq
	EG+ChoNeN1u2plb3unSaqkxjVuMcnsklJy50eleI4kwH9PQuJSb5AJji214vwOkxVR0f7wzksIlrL
	0q3/9XRSUj275LxZm7CyrHWUQ1RXz/B3BArMfnfHLxiP8UzrywpU/OaPnNIWaMsUo2dE1idIuOVPx
	HMULTQMFhCCbV1Bd+gBYR9hOfXCrLtarWYPoFJIw1/g4duIeHL3KQ0rGrz0iBpQWVCoHmcaq6gLSW
	8lW+5kUkkri9a0rtQvpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkqt-0000000D2C8-0EkX;
	Wed, 16 Dec 2026 08:59:11 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkqp-0000000D2BF-2Y8Q
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:59:09 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7if1860015
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=; b=a4INce/5U/gmFP2A
	fG/iMwFooxZ6co6m12tMKR156W7sbTE4aPjH8LeTVeyphMkkMUzNWgDQuhytWf8Z
	DZlEzDBo/uDucPEdW8XDWIPiYQ8XadXGu8t1NknVc+NYE8BUTasqO1HzU2ag+uwY
	0ayw1gZEA40LyG/iN/7efWleEVIOihJUJAVcCg849ooq+ZsetZA6PB1hApAS/1kc
	Rs0OUrvYQaQls0V2gpOUJLawNhiTzWKAw96WxzzF3LitS2dOHSTRaeYSrbU0OG/P
	D1JAE8XU3OmkW9kD3HaNKF0h3gC4fU/VkpdJA0laLjlMoLV4I9yB5/leDENGmdRX
	dQIOXA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn52ref-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:59:06 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so1610915a91.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797411545; x=1798016345; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=;
        b=gSIsBA9k5+xJfhT1hCPSDj/cAONIGOtAhRKOd9NWwq01Q87N0cjWUhh27HzEk3UfQd
         y0TYRRTDsjqRET8vOrBtZEBGjCRg93dddqle70QcuXhdfabohyIUrgISdOVhOEzjGoYj
         AM0AU+reASuviqGOfFQGn/rpeMZDcZJVCFmGWnDYoxE2YqT3908/b0zIsmBms94KU9+x
         0zpwxBWWYWbOlfQuk2Pyl6CM675LciLWWtJAIitQbut1lijht7v4orF0wXX+3kZrYcIz
         ogU9KPmwWAedtLKaCN6ZiPs+g8BlVETbCmUDK6u8IYmMOJcgi0kn2TlQpBXvkvAZahsR
         eU1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411545; x=1798016345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=;
        b=bP7O7WHlBd50nG2SR6ogVdOWSY9gDGFjkKyclETkHZ64GNhRFZTR35QpKKQ23w52Nm
         TJB1c+TJntbcG3gky4KBcWfXKqPhZZ0nb+kSXLYVgl/VYU7W8Q5N8m77E8rbgW6XykSF
         yW7IJ60zuhHASayH5IWYji6n1wZYi9W/YT5J8u2+VOqBeyBO9AV8A6og4drBfD0S+FLV
         6rKw6cNhkGW+05yDSpZEDxV+L0E/N7Maitinwue1Jxn5yXtBv31rHmzCbRvNmB0lcyyO
         GR3AlRkUmfVQCu7EC4N3GVutR4QWAeTADfp42QIoCid2ToA7aEuVpHuCpYD5L0vdlKsV
         ky6w==
X-Forwarded-Encrypted: i=1; AL+hErGRlbIrJMftMknIf4nmV5d9x+yCuEo0dEzv2K6k2/JkZibxLIiU4dAwgYgRZCdwck43V1X90qx2cBchtKn95E7k@lists.infradead.org
X-Gm-Message-State: AB4q+uGn5WKffhxpVBXUi9Elaz7Uf9Q/nh3sO9A8x52WOvBdrYmPy3Tk
	ZnOnkiMHzkIezN3HuJkCB34aOv8bpQItaGYWfBcxfL6IbbQt0kg7IBXUSp1SGQTWHkdIKKkaJn6
	cwGd6mWvS568ILNMn/+GErTZ2xbW7pXUR/+/PU40YTWXLAWLR618fVCG7VRneqQ1isSIBK92cO9
	IVxA==
X-Gm-Gg: AZFdTZd/NLtGYSLrHiFC9ujbT22olJL8VaKC23FOzhPA8XuFTkXCgRXK8bvpeLfjhQ0
	tpTfFLpOLFVwMaf5Jw8EuM85I0dlUMWepz+wYEdbOk206Ebww+FBoey1ig5wZGe+4Uo1NhLw26c
	hUwNfI0X12rblfGnS854C9NpYgoAzUwi+0vtwBaIbPPH3k8doSfT02kzEesS7Y/Tsqf3ftoHEIU
	x9nLtF1Wu7el2Tjk4K+bOytvYJ4TFRRlQuCNHjtthq0u8yuejl1TYeeMigq7REWYJxJxP0pmEpJ
	poBusa+CC7C6tIKM1s0gtAYaKwZ16BB2Fut3egXEb2pPjJDy15TKZYFin++c3XMlpFYLuIOr5Xw
	yeDEVbYZDZLtQO58/78yOz4+95DvahlmLlr7Hczj9pV7p6UqoeI9TIMfLL48PZtGvkQDjeD5BkR
	WdLTH2ZBtaXKJlQ1Cjrw==
X-Received: by 2002:a17:90b:2810:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b946194975mr1581043a91.38.1797411544769;
        Wed, 16 Dec 2026 00:59:04 -0800 (PST)
X-Received: by 2002:a17:90b:2810:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b946194975mr1581014a91.38.1797411544166;
        Wed, 16 Dec 2026 00:59:04 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm4580800b3a.28.2026.12.16.00.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:59:03 -0800 (PST)
Message-ID: <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:28:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
To: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Andrew Murray <amurray@thegoodpenguin.co.uk>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
 <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 1_fGG5a90Ty612Nvk1_eV9DyXw3o-v4N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX+NTW0KsvjuP2
 aes9jfTIAYSC/c98EJBGJ9gXxz2EBmMy4KR7YbvqGHMoFZMt6maxvxFt522eorsir9Fr7qASTzE
 B8lTWoZWKkdOEMpA8tzMD275mb4jKTI=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b2252da cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=wkeGY2_SnpJRKNgFY54A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX3FT6ULzztD35
 F7a8AA0Pelg2bmoTOOxr8438D1m+Tv8iSFym7W+ZnshKgltRD07cVt3Ra48wozTcXvt+bS20e/d
 V40RROuKlbuasfazqht+6QqE9Hl9AJvPm32QrZS17bph8bbt2h4PcgE71dzfZHZ41csF+07+Yx7
 iLPgBDScl2s9HbCNQkrHOBz+RxGyXz+TYfnY4XTFO6FkVtyYxxSVWbx4wRe9JAXnE5NwkYo1rSB
 Fu38Y1QsU/xl+R5MxIKa+VBpJ2zT7FKLE2zWIdLI5ja+8GQ9Q/Eoadi3AAxsYuuT+BWfJgdj60A
 2u/szqeKjn5q1Fop6jKLcv16C3Ok4Kefrxxch8oQA3dd6V580pk3cYrbX+4ZAUxp3pXq74dYMG9
 rSzU+FRPccX/Nfv7MdYGffGBiOdd1y2Tdy5PMLAeNAf21/+DiucRxpU7jlzOuY2MSICTzkX1G+z
 TMRREA3kk6OvHEHmgbA==
X-Proofpoint-ORIG-GUID: 1_fGG5a90Ty612Nvk1_eV9DyXw3o-v4N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1011 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_005907_646365_BA92870F 
X-CRM114-Status: GOOD (  34.26  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/12/2026 1:07 AM, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
>
> On SM1 the controller sits in the PCIE power domain, which genpd
> switches off in the noirq suspend phase.  The driver has no PM
> callbacks, so the controller comes back unprogrammed and the first
> config access to the Root Port after resume hangs the CPU.  On
> ODROID-HC4 (ASM1061 SATA behind the port) s2idle never returns
If genpd is powering off then you can use GENPD_FLAG_ALWAYS_ON on that power
domain.

- Krishna Chaitanya.
> .
>
> Add noirq PM callbacks that call dw_pcie_suspend_noirq() and
> dw_pcie_resume_noirq(): suspend broadcasts PME_Turn_Off and waits for
> L2 if the link is up, then calls .deinit; resume calls .init, programs
> the Root Complex, MSI and iATU registers and restarts the link.
>
> Set suspend_poweroff when the controller has a power domain, as on SM1,
> so that suspend enters L2 even when D3cold is not possible.  Without one
> (G12A, G12B, AXG) the generic code keeps the link up unless D3cold is
> possible, and otherwise runs the same sequence; neither case is tested
> there.
>
> Send PME_Turn_Off through the apps_pm_xmt_turnoff bit of PCIE_CFG0
> in a .pme_turn_off callback, so that no outbound iATU window is needed
> for the Msg TLP.  Bit 12 is apps_pm_xmt_turnoff in the description of
> this wrapper in the Amlogic A311D (G12B) datasheet, where bit 7 is the
> app_ltssm_enable the driver already uses.  I have not checked AXG.
>
> Fixes: 1f8607d59763 ("arm64: dts: meson-g12a: Add PCIe node")
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
>  drivers/pci/controller/dwc/pci-meson.c | 37 ++++++++++++++++++++++++++++++++++
>  1 file changed, 37 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index 627470c83bb5..5de3833ab553 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -9,6 +9,7 @@
>  #include <linux/clk.h>
>  #include <linux/delay.h>
>  #include <linux/gpio/consumer.h>
> +#include <linux/of.h>
>  #include <linux/pci.h>
>  #include <linux/platform_device.h>
>  #include <linux/reset.h>
> @@ -27,6 +28,7 @@
>  /* PCIe specific config registers */
>  #define PCIE_CFG0			0x0
>  #define APP_LTSSM_ENABLE		BIT(7)
> +#define APPS_PM_XMT_TURNOFF		BIT(12)
>  
>  #define PCIE_CFG_STATUS12		0x30
>  #define IS_SMLH_LINK_UP(x)		((x) & (1 << 6))
> @@ -401,9 +403,22 @@ static void meson_pcie_host_deinit(struct dw_pcie_rp *pp)
>  	meson_pcie_power_off(mp);
>  }
>  
> +static int meson_pcie_pme_turn_off(struct dw_pcie_rp *pp)
> +{
> +	struct meson_pcie *mp = to_meson_pcie(to_dw_pcie_from_pp(pp));
> +	u32 val;
> +
> +	val = meson_cfg_readl(mp, PCIE_CFG0);
> +	meson_cfg_writel(mp, val | APPS_PM_XMT_TURNOFF, PCIE_CFG0);
> +	meson_cfg_writel(mp, val, PCIE_CFG0);
> +
> +	return 0;
> +}
> +
>  static const struct dw_pcie_host_ops meson_pcie_host_ops = {
>  	.init = meson_pcie_host_init,
>  	.deinit = meson_pcie_host_deinit,
> +	.pme_turn_off = meson_pcie_pme_turn_off,
>  };
>  
>  static const struct dw_pcie_ops dw_pcie_ops = {
> @@ -429,6 +444,10 @@ static int meson_pcie_probe(struct platform_device *pdev)
>  	pci->pp.ops = &meson_pcie_host_ops;
>  	pci->num_lanes = 1;
>  
> +	/* Genpd switches the controller's power domain off in suspend */
> +	pci->pp.suspend_poweroff = of_property_present(dev->of_node,
> +						       "power-domains");
> +
>  	mp->phy = devm_phy_get(dev, "pcie");
>  	if (IS_ERR(mp->phy)) {
>  		dev_err(dev, "get phy failed, %pe\n", mp->phy);
> @@ -477,6 +496,23 @@ static void meson_pcie_remove(struct platform_device *pdev)
>  	dw_pcie_host_deinit(&mp->pci.pp);
>  }
>  
> +static int meson_pcie_suspend_noirq(struct device *dev)
> +{
> +	struct meson_pcie *mp = dev_get_drvdata(dev);
> +
> +	return dw_pcie_suspend_noirq(&mp->pci, false);
> +}
> +
> +static int meson_pcie_resume_noirq(struct device *dev)
> +{
> +	struct meson_pcie *mp = dev_get_drvdata(dev);
> +
> +	return dw_pcie_resume_noirq(&mp->pci);
> +}
> +
> +static DEFINE_NOIRQ_DEV_PM_OPS(meson_pcie_pm_ops, meson_pcie_suspend_noirq,
> +			       meson_pcie_resume_noirq);
> +
>  static const struct of_device_id meson_pcie_of_match[] = {
>  	{
>  		.compatible = "amlogic,axg-pcie",
> @@ -494,6 +530,7 @@ static struct platform_driver meson_pcie_driver = {
>  	.driver = {
>  		.name = "meson-pcie",
>  		.of_match_table = meson_pcie_of_match,
> +		.pm = pm_sleep_ptr(&meson_pcie_pm_ops),
>  	},
>  };
>  
>


