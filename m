Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A176606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jgVjKZLs;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RN2FuX4V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CxFXaK7g//W2RFyzd6CkbjJfNWxiiSjdf4LsoySotPI=; b=jgVjKZLsq5jWp4
	eiS/fgwhf7o4iJSJtdIeXbBarcfkGjhMtUbifC30YlVGtf/kH+slLUpCV3YkYLO/YODOf3EqyHsdv
	IUpZSpFR128pX7T6IgTEnKHHokBV812Vp9Z68TnqW5rBXjYC4umrtV7xiqXW+dbwdr0R/D81AHoV2
	9AIjwDnVJ/751oSYzn0tuycGykzjRZbsNJVkeGbpDvXganTylyBsftziowJSwcrylyxRxTPKsEoad
	AEKXrNDNckWn5OhbAhciuc9FQUJ1NZAtHD5C+RYfq5deKifybtMnpFGBhj+xiInWE0t1IoYUUnv2j
	kdRrmJQkWbwNqZW85d8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Uj-0000000GOCc-0IJG;
	Thu, 17 Dec 2026 10:13:53 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Uf-0000000GOBW-32uo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:13:51 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2E4BE1476;
	Thu, 17 Dec 2026 02:13:45 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.92.171])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C2F5B3F628;
	Thu, 17 Dec 2026 02:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797502427; bh=5Ixfn/Xt6Sw0Vpj34Myj1tkSGsRrsnmDlbCi++iIjs0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=RN2FuX4V0663+YN1pkfUV9ra1AIcvsLoBZs4dVK7L1Pe7cVUexrfE9JIftsdq8zhd
	 a0WAg1YTtWeElyLhYsEHW8a32KMSEQ9tJ2QFjxJbq/rFrP0TMhXmgFLv9W0y5mb6/6
	 kTq5he4ZcHfQH1Gn6V/AO3DfWaTTBs7gmQZdgyow=
Message-ID: <3bbcfdf9-9315-4506-8d59-e30c8a87bc8a@arm.com>
Date: Thu, 17 Dec 2026 10:13:44 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: arm_mpam: boot-CPU-accessible MSCs are not restored across
 suspend/resume
To: "ping.li" <leeonion.muyu@gmail.com>, James Morse <james.morse@arm.com>
Cc: linux-arm-kernel@lists.infradead.org
References: <20261217030605.3422133-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261217030605.3422133-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_021349_808947_ADEC6A8E 
X-CRM114-Status: GOOD (  25.26  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ping,

On 17/12/2026 03:06, ping.li wrote:
> From: Ping Li <leeonion.muyu@gmail.com>
> 
> Hi Ben, Hi James,
> 
> Consider an MSC whose accessibility mask covers all CPUs - for
> example a memory-side MSC - or a cache MSC in the cluster that
> contains the boot CPU. What they have in common is that the
> accessibility mask includes the boot CPU; let's assume that is cpu0.
> 
> During suspend these MSCs are powered down, but the arm_mpam logic
> only invokes the save callback once the last CPU in the MSC's
> accessibility goes offline: mpam_cpu_offline() calls
> mpam_save_mbwu_state() when the MSC's online_refs reaches zero, and
> during suspend cpu0 never goes through the offline callbacks - it
> enters PSCI system suspend directly. On the resume side the
> reprogramming in mpam_cpu_online() is likewise gated on online_refs
> transitioning from zero to one, which - apart from the one-shot
> cpuhp setup replay at boot - never happens for these MSCs. The net
> result is that after suspend/resume the registers of this class of
> MSC are not restored: the bandwidth limits and cache partitioning
> silently stop being enforced until schemata is rewritten. The monitor
> configuration does get reprogrammed on the next read by the
> config-mismatch check, but the counters restart from zero with no
> correction, and the per-PARTID allocation configuration has no
> equivalent path.
> 
> I am not sure whether arm_mpam was originally designed with
> suspend/resume in mind. If it was, then the above scenario looks
> like a bug to me.
> 
> As far as I know, most SoC products power down a large number of
> power domains during suspend/resume, including the DDR subsystem and
> the CPU clusters, so this is a problem we must solve. The resume
> firmware re-initialises the DDR subsystem on these platforms, but
> the MPAM window is owned by Linux and the firmware has no knowledge
> of the resctrl configuration, so the fix belongs in the driver.
> 
> If I provide an implementation for this - the direction I have in
> mind is PM hooks on the MSC platform device, reusing
> mpam_save_mbwu_state() on suspend and mpam_reprogram_msc() on
> resume, with some care not to double-restore MSCs whose CPUs
> already went through the cpuhp path - would you be open to such a
> series?

Support system suspend is reasonable. Jinjie has a series[1]. Please could you comment on that and let us know if it
fits your usecase.

[1] https://lore.kernel.org/linux-arm-kernel/20261126125607.2304487-1-ruanjinjie@huawei.com/


Thanks,

Ben


> 
> Thanks,
> Ping


