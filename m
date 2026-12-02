Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86531606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fKGYfBSn;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Zk6beZiN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eT+Gtxol5Ok6SRI2JDIJJPZo/tkZPmg029E7Mpgjmgg=; b=fKGYfBSna+9n3i
	XppGHNKs/jUjoaSJVMXjmOabhr3XNr71MD0U+p8QZiXnQWfSrB91r/bi3HkROi8Tb5WSYJQhkN6yh
	+MLxNWJrOjvJmpQlxEqy9t+UPJ+p/WqV7cBWlPUZmM7BCf86b07amqjleK3rGCjmQbTZ8nSqvDigS
	GFoI7axtJwl4fbkrSB0SfiZ/0a7ly/t0qj4ds9EwdbUSTaWwpR3+T0tAY1YJcaqUfRnapbgvA1gQT
	DCT9Nt1H9Ab+lBsSmU0yKD1hdAI5u0xIFjJSM0BoFCzlQkH5+IhksFEOHytncLIFHnijyVhJVTzk0
	XN81MC03FTqhiZFYgCoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjCi-0000000BRfR-1fIo;
	Wed, 02 Dec 2026 12:12:56 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjCc-0000000BRe1-1WFr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:12:54 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D56402F;
	Wed,  2 Dec 2026 04:12:43 -0800 (PST)
Received: from [192.168.1.102] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E8AA53F86F;
	Wed,  2 Dec 2026 04:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796213566; bh=pJHWI0S8FmxMtPLvCvwcqefD2onIOGoLpM1jlKR2bYc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Zk6beZiN6RAVDGFnhxdHZl9oouR8gHaCBvhV9JDAy5dbRWUI3vf8w9ZQWBAn8g1xv
	 nHoS9VymrLk8e/dBH8XERtkkKgRO/SClj0dIgeSKlKOmhXYvCioD3TgvfhOQ3Kplju
	 B7ufC9IJa3h+6C2e+Pw3utxOiowC1qmfknEeoT2w=
Message-ID: <6a4bf2fd-f9ee-4d41-b9ab-105871f1b732@arm.com>
Date: Wed, 2 Dec 2026 12:12:38 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] Fix Shikra q6apm DAI under KVM/EL2
To: Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>,
 Will Deacon <will@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_041250_482563_6D158BFC 
X-CRM114-Status: GOOD (  23.57  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 7:55 am, Mohit Sharma wrote:
> Shikra's q6apm DAI is hosted on the modem DSP. In the hypervisor
> configuration its shared memory is assigned directly, but when Linux runs
> at EL2 it owns the apps SMMU and the audio stream must be described and
> mapped there. Using the normal translating domain causes context faults
> because the firmware consumes SID-tagged physical addresses.
> 
> Shikra also retains its reserved-memory carveout as the backing pool for
> the audio DMA heap. The EL2 overlay adds an IOMMU description over the
> base DTB, so the resulting DAI node contains both memory-region and
> iommus. Allow both properties while continuing to require at least one.

That sounds like you should have an iommu-addresses property for the 
reserved-memory region, so it can be treated as a proper identity-mapped 
reserved region in the IOMMU layer. And if a Linux driver is passing 
physical addresses for any _other_ memory, instead of proper DMA 
mappings, that would just be wrong.

Thanks,
Robin.

> Select an identity domain for the Shikra q6apm DAI. Also allow
> modem-domain q6apm DAIs carrying an IOMMU specifier to use the DMA/IOMMU
> path, while retaining SCM assignment for modem-domain DAIs without an
> IOMMU.
> 
> The series is ordered as follows:
> 
>    1. Add the Shikra-specific compatible and allow both memory properties.
>    2. Select an identity domain for that compatible.
>    3. Add the compatible to the Shikra q6apm DAI node.
>    4. Select SCM or IOMMU operation from the presence of an IOMMU stream.
> 
> The Shikra EL2 overlay is expected to provide the q6apm DAI SMMU stream
> description. That overlay change is maintained separately from this
> series.
> 
> Validated on a Shikra EVK booted under KVM/EL2. The q6apm DAI probes
> through the IOMMU path without the previous SCM/IOMMU mutual-exclusion
> failure, and playback and capture use the per-stream identity domain.
> 
> Changes in v2:
> - Updated the patch subjects to follow the conventions used by the
>    respective subsystems.
> - Replaced the q6apm-dai schema's oneOf requirement with anyOf. The
>    Shikra EL2/KVM overlay adds iommus to a base node that already contains
>    memory-region, so the final node legitimately contains both properties.
>    The schema continues to require at least one of the two memory
>    descriptions.
> - Link to v1:
>    https://lore.kernel.org/all/20261119164705.1594066-1-mohit.sharma@oss.qualcomm.com/
> 
> Mohit Sharma (4):
>    ASoC: dt-bindings: qcom,q6apm-dai: Add Shikra support
>    iommu/arm-smmu-qcom: Use identity domain for Shikra q6apm DAI
>    arm64: dts: qcom: shikra: Add q6apm DAI compatible
>    ASoC: qcom: q6apm-dai: Allow the mDSP IOMMU path
> 
>   .../devicetree/bindings/sound/qcom,q6apm-dai.yaml        | 8 ++++++--
>   arch/arm64/boot/dts/qcom/shikra.dtsi                     | 3 ++-
>   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c               | 1 +
>   sound/soc/qcom/qdsp6/q6apm-dai.c                         | 9 ++-------
>   4 files changed, 11 insertions(+), 10 deletions(-)
> 


