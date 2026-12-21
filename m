Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E47606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 03:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fk8WlK6k;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C11+I7Qt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELMgCEcV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=; b=fk8WlK6kAwROZB
	d1nHaoJ2ZwHGhpBPpWB7tuq6bdmWtYHhQ+hB56I/+15vKcixoVk4sq0z/LdUwlx9swb1+PK2WF3yb
	0oTzLzDY5HKDdGGb3yH+KTOm2mEoMrXCGylqOhw1s1FPGOxzcGCc7sj/QWY0pRT13Jar3cz8gl7Zy
	zbc8UUVo09nSxEidmByShk6YTGPeUsDUexSbX16yH6BEMdn1qG0BkVGrE/FUVifoju/4dU9ap5NV1
	NjeSPG64AXXal4D6DYfyk71ZPLfFEc+2IEem7TbdLAlJL3EpgZlFc8A/rKPsosIE6OEyXK1URqkx0
	VuVP1C2B+xA6a1wdvaVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfUMF-000000078Te-0k1A;
	Mon, 21 Dec 2026 03:46:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfUL0-000000078Qu-0PCq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 03:45:43 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0wDjH2051490
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=; b=C11+I7Qt8lrrHpQl
	0E8YC27fGOVfUWS8dK1cXcFdVRJzgETcuX//xvyduAAIUaygwP8nfadml84ERafY
	f0JKy6lrg3tTeHf3EUp1AV4lV8UrjN3ORg2zkJVT/LrBbzUxkFNRl+c4glQI4BNP
	WtN/EIh3Hwkp7TGYIyHechlvYOMg0uouzqLDaH0r/2w4AXmKUKA8/qJtq1SYokNd
	JK95d9f3vNrEnn0SxbhW9ryDYjkLwPGqj9cLaJyoZFqGOYqSs3/6GnPOdoZyjx2Q
	1WdmghplFUtkLrYXN4RucsX07yyVo3TSI/PqS5+JN8Wh4cXNcLY+hKCvIYKLHkUl
	6e3WTg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hvkmy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:45:23 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso4590912b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 19:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797824722; x=1798429522; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
        b=ELMgCEcVZ2yLlFQ3rTglKLdtAQzGmIEkDXqiprF6dK51bu01ssjYsJQ+ODS+PX0MbJ
         Tm0DHzetHjGBMJPbr20auVPiI2koOfPcGtxLAphUhDpWagj86Q3VKLf5nRNQEBgfZRlE
         r2h8o9TdOGE8ptiWVqwdPSbaSzxhco0Me5cfgufji1JTgWWC+4ysEDs5bxp4MRY8qDeh
         TuSJjqshHjrdMj5ymTzIy2ZjZhSHNKVvSjH200NpT1m8e710jACx4z5SkinIjxNAT1zw
         IMnKASI1m3gM4dvdu+LQ973i0ceMip693DVlZ2p1eDCTAkU8DjcaGYVzc1/Y2NEenMfK
         mQMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824723; x=1798429523;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
        b=lWQ5HAwH3jUGV9JaFTFDwO76CGsTqPPEEyLz6/cKOEqY4u8e/IaHGNvrf8rmNsu4tR
         7dpX2bdXcgkDPXUwZ1BvQ4dbengdDWgyUcPDE+lbHMe2sVrp+N49RKPIb7l3LM9hjw7r
         I7JkyRieiaFTqkgLQIri0/Plsh/hsZLuFqiS0NZiEQLDgCfB2K5OIvXZVfPkkPKJOtUD
         BoQQDiQgirq2WsT47/UvQVseMZ4zLz0an/dLY7A2RbuGSjwTLJsgUDQQkGur6ZMfF8Hp
         788Yn0Ie8+Gs6wrEele4VkLgA74S1sbWBLJgqADEiBXsDyY/+qo9r3KDpEOZk7ad/lRz
         ORtA==
X-Forwarded-Encrypted: i=1; AL+hErG5roWFN9mF3O2xmyiT8V3ulTDfxOEuXl0cHVY67Lrziv87QxUF4v5/UvG8bkdK5kTPOSdk+uULVjejHE9XKGw9@lists.infradead.org
X-Gm-Message-State: AB4q+uEWdsmKScdIahsKoJYydlfQzub5Y41RFMKFyhnwemU5xKPAAqzI
	4MK4ukq6EEjRD68VRoTGenfD/1diLXVGjpX6qAmbjpTTUxznE11mZts7oW63z6TWZd45oMoKZh2
	+JWN4enBSFxFSjSX1icDkalurettq75KP3Y7W/jGtTpd6rRfMNer5Ofd7kooF8E9EiJZi/xkHTB
	M+og==
X-Gm-Gg: AZFdTZcmwNCNq3F2U3a7daCZIbXdXdq9QBmlN3lvReWiM/SBLn6R+mIvoy67uAl8qfr
	oIhNGfJAPqGykQQBIMaIk3NfxbU88memJV/iYuWLwOJ77UsCb/Yfgf0SP12DRkLpnc9/z2z61G9
	vBTd0Uz+lgqSAXWU4EXYVeSve/9AY6c85wd97GoR7ZgRkgwcmK+PnmIZ/S45hnklb/stBIeJgV3
	W7jZxD546vR6cNeEkmfFb4zVukMgeyIWYD1ZSlIr9/HFK8A25Qg4EO2ndPyO/uKNZxTriP/Bgw3
	z53ig1wLG42V0MmZJzktVNIuOrQ7DYtgTO6u2AJLOucm0ElgclmJkD+5oxigl2imdngo6q5da65
	KWOF85GJtJNvrG8dS9PmWWKI9uKP20F5nwdsRzk+2PJ1TAr6tNDS8h5cc7vY8j9r/FkbThnM7Nb
	FPkpwnBMz3UHNBasuQkw==
X-Received: by 2002:a17:90b:4a0f:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3b9b41e8a0amr3802194a91.20.1797824722492;
        Sun, 20 Dec 2026 19:45:22 -0800 (PST)
X-Received: by 2002:a17:90b:4a0f:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3b9b41e8a0amr3802177a91.20.1797824721987;
        Sun, 20 Dec 2026 19:45:21 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm8924183a91.7.2026.12.20.19.45.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:45:21 -0800 (PST)
Message-ID: <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:15:15 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
To: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Lucas Tanure <tanure@linux.com>, stable@vger.kernel.org
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: NyYuDpDm-iWIi5oPBHEdvDvFob_HObn2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMCBTYWx0ZWRfX2wU7PqbpLeOE
 b9TbPOOqQUNma0N3XPgdpf6wA8Qoeigsq2eB+IpYkb0bOB32UDLS1dlLmaAprAovKvbU2yjcLjP
 SXUHLByWKCf/LPd9b3gEWD8yVWhlu/Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMCBTYWx0ZWRfX00Lh38AT/Ii9
 T4DsF8cOCMJUAJlRxYNhTnRJmqjtKESJRaKCtZkvWCZDWCGiUUAfFnZ1BAfxe+hGhb0+4ru+Va7
 O7haFR68vvBPKpUh2XJb3Wl9b2JB6fQsihDx7oC6FZCK+6RRJbF/zIAUNSaw/JZQ6ix093l0R46
 PkFgcLcwLyA/Q5sXBUZYwg/NlDq5Nl0a+MqStc/eJnNPOLql49rinyQsOau7DiCLTy9M/0SqkQn
 nu3K0TDpaFX6AXbiTWS9OJNPFLHbiyBHbx/STeWA8d7pz16YBCr8TWD/spjXGelqYAQQB5sjPUS
 QNdCOsLUiPSMVT8GJIymkzksZM55WSdLuRBE4blXemlOwnNtO8lm2c6Rf2hlN0w00MHLmfkc2vS
 /W7TUKHwOkFQKoHPS698za4BxuTRawKo2OXpwxQChY1LdpFcSgk13CKzXNSIMzke9Mq957i7N2l
 wXReJnU7Pf2RfaY0Zvg==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28a0d3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=YG64nluAAAAA:20 a=VwQbUJbxAAAA:8 a=_5xAYZxb5ROwfIj3SJkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: NyYuDpDm-iWIi5oPBHEdvDvFob_HObn2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210010
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_194526_285418_1C169DE0 
X-CRM114-Status: GOOD (  37.09  )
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/19/2026 11:59 AM, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
>
> The driver leaves N_FTS, the number of Fast Training Sequences the Root
> Port needs to get out of L0s, at the hardware default of 44.  On
> ODROID-HC4 (SM1, ASM1061 SATA behind the port, 5 GT/s x1) the link then
> drops when ASPM L0s and L1 are both on: rebinding ahci, which resets the
> SATA ports, loses the ASM1061 after 2 to 17 rounds, until it gets PERST#.
> Since v6.18 the ASPM core turns both states on by default on devicetree
> platforms if both ends of the link support them.
>
> More FTS make the loss rarer: it came in rounds 6 and 11 with 128, in
> round 101 with 192, and not at all in 1700 rounds with 255.  Set 255, the
> maximum, as pcie-dw-rockchip does.
>
> 255 FTS take about 2 us at 5 GT/s, but the Root Port advertises an L0s
> exit latency of 512 ns to 1 us.  Advertise 2 us to 4 us, which is what
> the RK3568 Root Port reports, so that the ASPM core leaves L0s off for an
> endpoint that accepts less.  The ASM1061 accepts at most 1 us, so
> ODROID-HC4 now runs with L1 only.
>
> Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe controller driver")
> Cc: stable@vger.kernel.org # 6.18.x
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> This is the N_FTS change that the cover letter of the meson PCIe suspend
> series v3 mentions; it does not depend on that series.
>
> The 1700 rounds with 255 were run with L0s on and the old latency.  With
> this patch L0s stays off on ODROID-HC4: 200 rebinds, then 3 s2idle, 5
> suspend-to-RAM and 3 hibernation cycles (on top of the suspend series),
> no loss and no error in AER.
>
> With L0s on, the Root Port logged a Replay Timer Timeout in every round I
> checked, with N_FTS 44, 128, 192 and 255, and with 255 mostly a replay
> number rollover too; with L1 alone there was none.  I do not know which
> end of the link is at fault.
>
> Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
> G12B or AXG board to try it on.  If you have one and see a device drop
> off the link with ASPM on, please try this patch.
>
> Yue, which N_FTS does Amlogic recommend for this controller?
I would suggest to use devicetree[1] to pass this information for the platform
you are using seeing the issue instead of hard cording in the driver.

[1] dt-schema/dtschema/schemas/pci/pci-bus-common.yaml at main ·
devicetree-org/dt-schema
<https://github.com/devicetree-org/dt-schema/blob/main/dtschema/schemas/pci/pci-bus-common.yaml#L131>

- Krishna Chaitanya.
> ---
>  drivers/pci/controller/dwc/pci-meson.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index fcfdd032d925..37d3a6780b93 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -287,6 +287,22 @@ static void meson_set_max_rd_req_size(struct meson_pcie *mp, int size)
>  	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
>  }
>  
> +static void meson_set_l0s_exit_latency(struct meson_pcie *mp)
> +{
> +	struct dw_pcie *pci = &mp->pci;
> +	u8 offset = dw_pcie_get_pcie_cap(pci);
> +	u32 val;
> +
> +	dw_pcie_dbi_ro_wr_en(pci);
> +
> +	/* 2us to 4us: 255 FTS take 2us at 5 GT/s */
> +	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_LNKCAP);
> +	FIELD_MODIFY(PCI_EXP_LNKCAP_L0SEL, &val, 0x6);
> +	dw_pcie_writel_dbi(pci, offset + PCI_EXP_LNKCAP, val);
> +
> +	dw_pcie_dbi_ro_wr_dis(pci);
> +}
> +
>  static int meson_pcie_start_link(struct dw_pcie *pci)
>  {
>  	struct meson_pcie *mp = to_meson_pcie(pci);
> @@ -346,6 +362,7 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
>  	pp->bridge->ops = &meson_pci_ops;
>  
>  	meson_set_max_rd_req_size(mp, MAX_READ_REQ_SIZE);
> +	meson_set_l0s_exit_latency(mp);
>  
>  	return 0;
>  }
> @@ -373,6 +390,9 @@ static int meson_pcie_probe(struct platform_device *pdev)
>  	pci = &mp->pci;
>  	pci->dev = dev;
>  	pci->ops = &dw_pcie_ops;
> +	/* With the default N_FTS of 44 the link can drop with L0s and L1 on */
> +	pci->n_fts[0] = 255; /* Gen1 */
> +	pci->n_fts[1] = 255; /* Gen2 */
>  	pci->pp.ops = &meson_pcie_host_ops;
>  	pci->num_lanes = 1;
>  
>
> ---
> base-commit: 42afe1f0e3020f9235be74e308c649a25470ac51
> change-id: 20261219-b4-pci-meson-n-fts-b9ea367e8569
>
> Best regards,


