Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B18606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 02:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=soB6xMua;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxJxKPIz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wKw4e6HMu8wY7hU255fzwhlk1bt5p9mE3Vd6hxZYEf8=; b=soB6xMuabvU4vX
	AbI7HxHgCVnv/F0QZqmYHFEr8tjb8DMZ4WRKCIMfoFOFNe9cUnOqAyMRYL6OeYNY2BMhZiU894uz3
	AG30ltpzBejKXtlQtYLXczy6hYH+eYDLDFLFkoZsgVZ1qOzLDa9g7DPbKwvNciSxCuLX+U+vIdg65
	eo5ADOWAEEbqFOuv2cF7g1aSPv1rzAtQ5NxnQCUVZLu1NWZRoFhvURhMJ7tK2/75+mxze87lNc8f6
	rqJ3K4mt3k6AjVdbJdMD9UKImn6Q/ZAD5U+f8pXzT8a+/OOoMcqJf9A7jCuO5IwkLBVMON8Ws4zPe
	U8yaIUy65Riq2mMv01+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIhq-00000009UUO-1Pvb;
	Tue, 15 Dec 2026 02:55:58 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIhn-00000009UU2-1XH2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 02:55:56 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f03f3631b2so1672505ad.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 18:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797303354; x=1797908154; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKw4e6HMu8wY7hU255fzwhlk1bt5p9mE3Vd6hxZYEf8=;
        b=oxJxKPIzcLhDIxv1iFdqehx08Em/boMAvb6t5B7vPzU7D5oOTXEGxF6GIDPcDl87ub
         /34QpC6M1FPBHVmnFBwkZhV4ShyJrazqN/1jZa2MVQJXfI9zh+L/DtUrRoGb0p/RTgfT
         Iil3Kg3weBkOn2AaolFQu9eyOXFw+qpxSTyKz2t5qOZdtxFANsjBOG0mc+sWXUul9S9y
         lRLEW410kF0IFYgQwtKEEcvDHBZZO14WRo1lSSzpPHYjSajjotg9421n8Q8HHMVKBmIN
         etFS3k4sWa4Ymq+rd9BrRn3Bh+Qq0Wcfj/Oy1IrW8oFb6zswarKhReKuZ91vsBd1/bzz
         5w9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303354; x=1797908154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKw4e6HMu8wY7hU255fzwhlk1bt5p9mE3Vd6hxZYEf8=;
        b=Z56lrRAqBtFlqZex9b5/e0+k3vuyGmLAGCcIhfCgqy3QPRpTeMyITilEmIqAk1v6/9
         SgLkhAUdwK4f3yQYFxKaiYKX2aiFIqQ5TYlyz4RwNxoeHwikVD16vwnRG9RPQDN9ejIG
         ZCKmFqN2bzP2Egy2ewMkm8GVxKLIykzvpmE/vt5jAROpTSwgMNvMMOPhmJDi/a+ZEZtx
         BigSTy0tV9RsJ2f7HtX7Kxr9ZsADgPhZ/nPkZ505MLkTgr7/0rLKAqzxP3T5RDSqeAWX
         7qTZSkAWwYztER5UcL/hji2fYigsu2gCvzEUGzNjpzMKBOB+FhEmFRxXj4er7wJBxupl
         s9EQ==
X-Forwarded-Encrypted: i=1; AL+hErFX7USO79gBTbNNweQp0AxvvHYcB3Zo5HruihjnGiEvfohE+HGv+HxRA1/4et0r6dS33cllCOUDGVqX6tgI+vQm@lists.infradead.org
X-Gm-Message-State: AB4q+uEINH8YkpIuffaeKGf2jtKqbgu2gPwbysYxMihDPS54zG6XFnvy
	hF9ALE1T9CxsCI+Nh+iTkct6Ggpej/6wjT5FYEKyqn+k2dPEV8u17L5Ly6vmTa+d
X-Gm-Gg: AZFdTZen8x1a0+EjaCCR9Wep+ztyoTv4xRhBs8ighaUVcGo12OKzpPmndCcVAiyfDOz
	BzY3BqXcUSkyHlvdUDnZYtxJ7I0i8tXBWx0NS8VZDGpI7hPP59h7L2jVQvXG0r0BifCle9Vof0I
	/veRi6TAmfA7oa4I52y6VHuXOAupXitHKJQQTmKjVirTrwxgOrRIiPLKrTV9bhQLrmUwEddvy5n
	/DdIY4KfDilhdDYuVrhJEYxEO0nUlprDWvfptaHdSfoF3ePS1MrxHUP+t2nJHwRzkWUOxR2p9TF
	CVFUqSmmwn0S+HMaeXYnT/vhAcl0C1xrKQnKEKVgGT6nJiev1IWUy16gAzaS7/VX0qoFRR+UTXk
	aXzS7eXRDSl1zqnoMGI/mqZN744H2VGa+7aXfLaeuiBYaqcAU1ur4gxp9vNK51iqJaZuKmOyjvi
	bISQzEt8ZZYvyTNpfeFqcS8ohl5CwFSiN7SJqcGo4W1utYNKrZDlYuw/hxHDMfwLZ7GcYQh+3Db
	k4uHETglhNPBb3XG5J8DBSjH2ouKetglPYiyzmt8CPlgPeLaEZQa5Qn5y1GW59q+8QZCjmir0Ib
	XTxm16PKSMK0wN56w/FIVeswHn/BaBz6Yw==
X-Received: by 2002:a17:902:db02:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f5045b2db5mr7025745ad.29.1797303353794;
        Mon, 14 Dec 2026 18:55:53 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e488csm3066095ad.4.2026.12.14.18.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:55:53 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	James Morse <james.morse@arm.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: arm_mpam: memory-side bandwidth QoS questions
Date: Tue, 15 Dec 2026 10:55:49 +0800
Message-Id: <20261215025549.104410-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <7370fe25-b780-4468-996c-d5ba7aa2c5a5@arm.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_185555_417277_77F1DED5 
X-CRM114-Status: GOOD (  51.53  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

Thank you very much for the detailed answers - this gives us a clear
picture of where things are heading.

> Hi Ping,
>
> On 09/12/2026 11:32, leeonion.muyu@gmail.com wrote:
> > From: Ping Li <leeonion.muyu@gmail.com>
> > 
> > Hi Ben, Hi James,
> > 
> > Four questions about resctrl's memory bandwidth interfaces and
> > tooling, from a platform we are bringing up with five DSU clusters
> > (each with its own L3) and ten DDR-side QoS MSCs (memory-side).
> > The real DRAM bandwidth is around 600GB/s; each DDR MSC sits on an
> > interconnect port whose theoretical maximum is 512GB/s, and traffic
> > spreads roughly evenly across the ten ports.
> > 
> > 1. MBA granularity through resctrl
> > 
> > MPAM's MBW_MAX is a 16-bit fraction of the bandwidth at the MSC's
> > location, but resctrl's MBA schema is a percentage, so the finest
> > step userspace can express is 1%. On our platform this is coarse in
> > absolute terms: one schemata step fans out to all ten MSCs and
> > represents 1% of each port's theoretical maximum, i.e.
> > 512GB/s * 1% * 10 = 51.2GB/s - about a twelfth of the real
> > bandwidth budget.
> > 
> > We understand the percentage ABI is x86 heritage, and on x86 mba_sc
> > gives userspace an absolute MB/s target by steering the same
> > percentage knob underneath - the driver does not enable it for MPAM
> > today. Is finer granularity, or an absolute bandwidth target, for
> > memory-side resources something that has been discussed or planned?
>
> Finer granularity, yes. Reinette's Generic Schemata Changes[1] introduce a native control mode where the precision is
> that of the hardware. For MPAM the native MB_L3_MAX control will be a more precise version of MB.
>
> For absolute bandwidth there's a series[2] but not sure if this is useful enough to justify inclusion yet. Please let me
> know if you have view.

Next I will try out Reinette's series and Jinjie's series on our
platform. If I have suggestions or questions, I will follow up in
those threads.

>
> > 
> > 2. The MBM overflow worker period
> > 
> > Our monitors are 44-bit. A 31-bit monitor at 10GB/s wraps well
> > within the 1s period, so the worker is clearly needed there. For
> > 44-bit the wrap interval depends on the traffic rate: about 29
> > minutes at 10GB/s, but only ~34s at the 512GB/s port maximum, so
> > the largest safe period has to be derived from the worst case
> > rather than the expected rate - for our hardware that would be
> > ~10s, a 10x improvement rather than 30 minutes. For 63-bit
> > counters, 2^63 bytes is about 200 days even at the port maximum,
> > so the overflow worker cannot serve any purpose. Since the sticky
> > OFLOW_STATUS bit only reports "at least one overflow since the last
> > clear", whatever period is chosen has to stay a safe fraction of
> > the worst-case wrap interval for the counter width.
> > 
> > Is making the overflow worker's period depend on the counter width
> > something you would consider - a longer period for 44-bit monitors,
> > and no worker at all for 63-bit ones?
>
> Hmmm, I'd certainly consider having them off for 63bit monitors. I'm not keen on an automatic lengthening on the period
> for 44-bit monitors although maybe some way of having the user configure the period would be ok. I'm also happy to have
> support for overflow interrupts in the driver with the overflow handler off.

If you are open to it, I would like to propose a small series about
the worker for your review: turning the worker off for 63-bit
monitors, and making the period configurable for 44-bit ones.

On the overflow interrupt: I checked IHI0099B.d, which states
"MPAM MSC support of an MPAM overflow interrupt is OPTIONAL." I also
checked with our design engineers - our hardware does not wire the
monitor overflow out as an interrupt. So the driver would need both
paths: use the interrupt when the firmware declares it, and keep the
worker as the fallback.

>
> > 
> > 3. User-space tooling
> > 
> > On x86, intel-cmt-cat's pqos provides a friendly interface over
> > resctrl: monitoring views per core and per process, and allocation
> > control. 
>
> What's stopping this work on arm64?
>
> On arm64 we are not aware of an equivalent - today we
> > read the mon_data files with scripts. The kernel's resctrl
> > selftests have grown some architecture guards but still assume
> > CLFLUSH and CPUID in places, so they do not run on arm64 as-is
> > either. 
>
> Richard has been doing some work to stop requiring the CLFLUSH and CPUID e.g [3].
>
> Are there plans for user-space tooling for MPAM systems,
> > whether porting the existing tests and tools or something new?
>
> I'm not aware of any non-test tooling plans. It would be good to improve the testing. I intend to do some work in that
> direction but mainly on the kunittest side. There's a lot to do so any help is appreciated. One particular gap in the
> resctrl selftests is testing for the mbm assignment interface.

Thanks. Before our next-generation chips are back, I plan to put
together a user-space tool. I will first look at what exists on the
x86 side, and if the tool turns out to be meaningful I would be
happy to open-source it on GitHub. I am also using the kernel-side
test cases - if I come up with any meaningful additions, I would be
glad to contribute them.

>
> > 
> > 4. Multiple DSUs and multiple DDR MSCs
> > 
> > We currently run a single-DSU, single-DDR-MSC bring-up
> > configuration, which works. From reading the code, as far as we
> > can tell the full topology is not supported today:
> > topology_matches_l3() requires each of a class's components to
> > have the same CPU mask as the corresponding L3, and
> > traffic_matches_l3() requires exactly one L3 for a
> > MPAM_CLASS_MEMORY ("There is more than one L3"). Neither
> > mpam_resctrl_pick_mba() nor mpam_resctrl_pick_counters() then
> > selects the DDR class, so neither the bandwidth limits nor the
> > monitoring would be exposed. We plan to verify this on hardware.
> > 
> > Is a multi-L3 system with memory-side MSCs within the intended
> > scope of MPAM's resctrl support?
>
> Yes but not quite yet. This will come from Fenghua's numa node support [4] which relies on Reinette's generic schemata
> changes[1].

Thank you - I will apply their patches and try them on our platform.

>
>
> [1] https://lore.kernel.org/all/b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com/
> [2] https://lore.kernel.org/all/20261130032447.3400694-1-ruanjinjie@huawei.com/
> [3] https://lore.kernel.org/all/20261114140108.36954-1-icheng@nvidia.com/
> [4] https://lore.kernel.org/all/20261109212427.1409204-1-fenghuay@nvidia.com/
>
> Thanks,
>
> Ben
>
> > 
> > Our understanding of MPAM and resctrl here is still incomplete - if
> > there are holes in the above, please point them out.
> > 
> > Thanks,
> > Ping
>

Finally, thanks again for your patient replies. Our next-generation
products will use MPAM, and it is a pleasure that some of our
internal patches and ideas can be of use to the community.

Merry Christmas in advance!

Thanks,
Ping

