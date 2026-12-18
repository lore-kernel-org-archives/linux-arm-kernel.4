Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68913606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nKYxofzC;
	dkim=pass (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=VenJJaHv;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=luxp2D7x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n7C6BFsTx+w4sd9Jnn6nYl5lwi/HrmJdRN8G44shV+M=; b=nKYxofzCooQuyR
	MNtibZE5FOLZOhuj0yRyyl/ZYcMaMt7ziUs2K2aNGgg58QRqoJsedBN387zpNNP5s/Yop5r1JLEla
	+sGJxmxG6r4Ec4tBHWyTBkfnTT4TaD1IdsFxeVjObIA2sjVrs9EU0GLoUWQyDUh2t0GCy0IfQJAo0
	5Bzc6i7v6Yw/g5Ue8pDMrlcNbK/uE4Rp5FZt3AdgMYiN5whRanVMGXcpJy43OYWgC7FIiiHhKfAsh
	LsapRCQRcUJzzxW+Gz0ADguDWeXR2CespCugpjtS5QhL0nd1fNvXonwNFNfjFpnX9T2LA9isiTxAf
	o4lSBDZ+qesuYuo18PnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUlZ-00000001w8C-2y8b;
	Fri, 18 Dec 2026 10:00:45 +0000
Received: from smtp.forwardemail.net ([149.28.215.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUlU-00000001w6P-3gNO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:00:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Content-Language:
 References: Cc: To: From: Subject: MIME-Version: Date: Message-ID:
 CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-e1b5cab7be; t=1797588039;
 bh=n7C6BFsTx+w4sd9Jnn6nYl5lwi/HrmJdRN8G44shV+M=;
 b=VenJJaHvV3mMmoCLmlHw617zdUN/zy8TQJMcikkbbw6lQyzkyP0hdaBWYibUXGNPdcYf5pHZ3
 wUuZvApq7ijw2CnCblom0jZRiGJhLxr40MPofvCKZQ+QujzmBGWPzhyObm+vqrjHCzp9qQs0HuK
 K5i/uc1ItId7ZT+gRGBZ9WVzWf88mmCBy2Ovfhc3UnNwgqCGBBGm5JgJvlYdy/QN6/14dpk8Bku
 09Gu5GgD+biIKFgZGOxfamIrw+uhXcsKOkX1J5C/Ow3dV5pRgIHEQ0nfukVmyKD5zvHdHWO/BDC
 790Jvesh6mNZ8gdNrOyuiTcZfs+BnRjiqbi1LQVyNpAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Content-Language:
 References: Cc: To: From: Subject: MIME-Version: Date: Message-ID:
 CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default; t=1797588039;
 bh=n7C6BFsTx+w4sd9Jnn6nYl5lwi/HrmJdRN8G44shV+M=;
 b=luxp2D7xT69utR/5Zv/E8VykGRySjSqr4WEsB3Cui7Z6Sy2ScBicmUVVfpgnm6lsQ3Jak3USX
 EPW73n6c2dpSf5VhozDr2Nic8t+Lw+wRy7H/wrDvyYwgWUMvC8LFWmJ22Y/qI1XQj87DKiJwrKD
 yRAFGMewHfhhu+KaJoxPnfc=
CFBL-Feedback-ID: 6b250440df8466ac8c243df2:afc1016b4b48432709a3ad597e6a016e
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b250440df8466ac8c243df2
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <f1f4ddfb-8ae7-47f2-a50a-4855b2d59b3a@kwiboo.se>
Date: Fri, 18 Dec 2026 11:00:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page
 tables below 4 GiB
From: Jonas Karlman <jonas@kwiboo.se>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Heiko Stuebner <heiko@sntech.de>, Oded Gabbay <ogabbay@kernel.org>,
 Joerg Roedel <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Simon Xue <xxm@rock-chips.com>, Jiaxing Hu <gahing@gahingwoo.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
 <20261217001735.3242899-14-midgy971@gmail.com>
 <8e786f4f-b64f-4d0a-b365-5411c681bfe4@kwiboo.se>
Content-Language: en-US
In-Reply-To: <8e786f4f-b64f-4d0a-b365-5411c681bfe4@kwiboo.se>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020041_372511_5A8DF91A 
X-CRM114-Status: GOOD (  27.83  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi again,

On 12/18/2026 10:26 AM, Jonas Karlman wrote:
> Hi Midgy,
> 
> On 12/17/2026 1:17 AM, Midgy BALON wrote:
>> On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
>> bus, so the page tables themselves must live below 4 GiB; with the
>> generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
>> with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
>> The PTEs can still carry a 40-bit PA (per Simon Xue), so only the table
>> allocation and the DMA mask need constraining.
> 
> Is this correct?, I recall [1] that rk356x incorporate two IOMMU
> revisions. One that does not have this limitation (i.e. VOP) and a
> different revision that have this limitation (i.e. NPU).
> 
> If I recall correctly there was no issues to use DTE/PT in >4 GiB for
> VOP, are you seeing this issue with the VOP IOMMU or only NPU IOMMU?

I just run a video decoding test on my 8 GiB RK3568 and the VPU IOMMU
does not seem to have the issue you describe here.

  IOMMU			DMA addr	DTE reg
  fe043e00 (VOP)	0x1_05a1_6000	0x05a16101
  fdea0800 (VPU)	0x1_059f_d000	0x059fd101

Fluster video decoding test suites all come back as expected, e.g.
JVT-AVC_V1 (129/135) so all IOMMUs does not seem to be affected by the
limitation.

A new compatible for the IOMMUs that have the 32-bit DTE limit should
likely be added, and current rockchip,rk3568-iommu should stay as-is.

Regards,
Jonas

> 
> The rockchip,rk3568-iommu compatible is for the revision that support
> 40-bit DTE/PT. What you likely want is to add a new compatible to
> describe the iommu revision that has the limitation you describe here.
> 
> [1] http://lore.kernel.org/linux-rockchip/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/
> 
> Regards,
> Jonas
> 
>>
>> Select the ops through the match table instead of overriding them in
>> probe: the RK3576 and RK3588 DT nodes list "rockchip,rk3568-iommu" as a
>> fallback compatible, so an of_device_is_compatible() check in probe
>> would downgrade those SoCs to the RK3568 ops as well.  List
>> "rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
>> v2 ops) alongside "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
>> a 32-bit DMA mask): of_match_device() picks the highest-specificity
>> compatible, so each SoC gets the right ops.  Matching on the IOMMU
>> node's own compatible also covers RK3566 boards, which share the
>> rk356x device tree nodes.
>>
>> Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
>> Signed-off-by: Midgy BALON <midgy971@gmail.com>
>> ---
>>  drivers/iommu/rockchip-iommu.c | 28 +++++++++++++++++++++++++++-
>>  1 file changed, 27 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
>> index 1fa3110b1..53f74fbec 100644
>> --- a/drivers/iommu/rockchip-iommu.c
>> +++ b/drivers/iommu/rockchip-iommu.c
>> @@ -1370,13 +1370,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
>>  	.gfp_flags = 0,
>>  };
>>  
>> +/*
>> + * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
>> + * bus, so the page tables must live below 4 GiB (GFP_DMA32) and the DMA
>> + * mask is kept at 32 bits for the same reason.  The PTEs themselves can
>> + * still carry a 40-bit PA (see rk_mk_pte_v2).
>> + */
>> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
>> +	.pt_address = &rk_dte_pt_address_v2,
>> +	.mk_dtentries = &rk_mk_dte_v2,
>> +	.mk_ptentries = &rk_mk_pte_v2,
>> +	.dma_bit_mask = DMA_BIT_MASK(32),
>> +	.gfp_flags = GFP_DMA32,
>> +};
>> +
>>  static const struct of_device_id rk_iommu_dt_ids[] = {
>>  	{	.compatible = "rockchip,iommu",
>>  		.data = &iommu_data_ops_v1,
>>  	},
>> -	{	.compatible = "rockchip,rk3568-iommu",
>> +	/*
>> +	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
>> +	 * compatible.  of_match_device() picks the highest-specificity
>> +	 * match, so listing the SoC-specific compatibles explicitly keeps
>> +	 * them on the plain v2 ops.
>> +	 */
>> +	{	.compatible = "rockchip,rk3576-iommu",
>>  		.data = &iommu_data_ops_v2,
>>  	},
>> +	{	.compatible = "rockchip,rk3588-iommu",
>> +		.data = &iommu_data_ops_v2,
>> +	},
>> +	{	.compatible = "rockchip,rk3568-iommu",
>> +		.data = &iommu_data_ops_v2_rk3568,
>> +	},
>>  	{ /* sentinel */ }
>>  };
>>  

