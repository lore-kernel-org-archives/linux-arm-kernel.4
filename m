Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897BC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g4MVhaLH;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=hkvDilk4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j7mX7gC97m3F2ciWnabb86TJGFvCtH3fmTL6he5qn9M=; b=g4MVhaLHMKHhox
	DtmLo4Hayla85UJsDT8cMwkfIS/SH2VZta9Pn7RdRGFkR/hmte0VVeG8EMBkL2DYZvn8/0fBHCby8
	DmpVNkbatsgtxR6dPQX+PH/kbn4NDGLGmhQkvKDWYsdZwBxkTQEvj531jRuWhhZhVftVz3E6/aQbY
	HjsnXAlpuRPEMMLPnvLrT7un+KCZV/y1RIXwP4J4sGNndSsV4+95GAPeqOyGWADNce7qftvKPwRZj
	0N+KVsAjY/Q3HPxKzEFOQz/CxgkjOhyT++uq7azEx2f/KeemcPAY97J5ho3OP3eGB6FkCskRKcFMB
	c5DAKL76c+70wTCYTtXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBfx-0000000GuAb-1SDq;
	Thu, 17 Dec 2026 13:37:41 +0000
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBfu-0000000Gu8s-3EKJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:37:40 +0000
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 37E1C401D2
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 13:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797514656;
	bh=j7mX7gC97m3F2ciWnabb86TJGFvCtH3fmTL6he5qn9M=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=hkvDilk4teczyLU8+nDpMbM68k5CvZIsjtPPTfgH9TzF1Q6SJbedfaeYFQvRmSuDh
	 PcztmwrH50zAGOW4EGGIlLwj5KTgQc4NU5ZYe33mhj7YLTSpjXSqVXpf4x2uopsevI
	 H8a95Pm9n69c/WUMYghJM3T56Nea5wibu38hwQPTMmz+wlLKmCJicRMLIq/R7z7FZU
	 +JD+5vFq4/fPCFeycaPgNgbTEaob03R9YMsd5jSoaVAqNsQK6W7rt+gtMreMKEz+u/
	 ImGszvtzwO9YQuEIYRE8EDKYDf6u3UGQraef+Fbwa/0A4aNlfPLJbZZPDu7f8q9NQv
	 msri7M+WKHEp61hro24rIGZT2dKkxp/wthIgIakJQaZTaHnaG/UmhJw8jqf+cgtc9v
	 eFvQmS2xkxqkiBerJAYqlWjRr5Lkyr6gJjMf/esYtuyPwGSh3DGD5fLpIovj0etGjV
	 +a9PUE1w3dN9dU/hQ8z1Ts5QxtPnN5QjPCj71sxrMVwgUev8Inp4qYSH20LParjB8V
	 hIjU9i3qROHAgLYhrFIDTT7tfF7tslIvFxvnFuS7EEqTEIkIl5OXb16fGefXy6PSl6
	 haxEUYYLO3T9q4FClu//OGat3QKPunhXlfCVWSUn56pTxkJLVVh6UHGWzmvjN2aN7P
	 TnVwx+ShwU8BvD9z2o12Mjig=
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c540ed8974cso69752366b.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 05:37:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514656; x=1798119456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7mX7gC97m3F2ciWnabb86TJGFvCtH3fmTL6he5qn9M=;
        b=mWpg7I9FbSCpdnvU+7u6JJqQpQt4wPIUfZC1sbDTGOV6t9mpjf+EiSqQ8SyOefyHGx
         bMvkHtshSR48RPzmMyCudgHIEA4G/TEvOOv4I3hMublKPOIlWQLr+0iKnvCfXexQ03J/
         rol95+BkRdKtnWDIHv0XgAMV/3vc1hfV+5HWMRmdEMb5+Ct4zZ6VY7mYcKLnaK9IwTHT
         yVsbQdu5wM8fasji53TGUCuSbzqusZr3IDGTIvnk93pMnsMrQtnAaARhLZ/hNT8l+Kh/
         hy8809K3HqC6S2iNzIFxbiAQcNje7Fz3tvR/juSWSWpYbzKsoPaZSw1Wc3F31s0bfBUA
         7fQw==
X-Forwarded-Encrypted: i=1; AL+hErFCLdcA16W1m98pYeqILbJLLAdedQCM3KYhhjn2xal0PKIipXE2cSp49OKh6NWjseg78dqyeyOCvL+7zEq5yB2V@lists.infradead.org
X-Gm-Message-State: AB4q+uFEkRlIHmGs1Zpv/4gsKflbuVneVlYEvDdj0VN2eIM19nysaBGv
	3LRd7nszJxzgxt9LdUtMjRB43Y7VY3Sx6fV3MTXmMgglupG8ZkD+WcvmgFkTO0UQN+9LCGG5l5k
	6ixDjMtpdh37sPfuixwixLQvxDko2CNtda6TFPuYoR0ifjeOsvU1lWXBnrO4ShJYNdqXg5+aIUI
	/FsEqMDqhgDDvglPui
X-Gm-Gg: AZFdTZfDcxsKZdCNhIZ2p/lrUI9A7njuKfmgIqKvtWMvWDuw4PI3e5Pa5+uxSsVBP+/
	UvhhOobrSMfmbNogriKv/kRNg6UCFUrCwkL+JD4n5sF02HQv2A0CavuDqjYXNM94+GXs6Ki5SgP
	aICMC7ex8zgP4otmV8wgp2paruHEN5TeOuASYs16+4GnhDIRVN+YxUyZVbvezX0SHnHn/VBos/x
	fjVOf0oV6V8Z1suBjKgEzPp+XPoLNeKnQUDLKHqRMk0r9e2TxyPJ02L+JWgrfzzVOlbohRQCCag
	0JAAvJ8IkuLwr2o2bf0mzq1bHyFAu9W2IhFpW7wM3Hjg2ie0TL18JqJlL68llR+1zx+57Uujqr7
	h5mHaOuWNmFdGzcaJ3tUJ1ZhCF0tdzJ5vI/hgPAdVrWAcagQPJb7CBD4gQxdNXqLBrvohDOfC9I
	+aX2RUgJJ9u9OWb2oAluqX2wzVmkHFa8z8/+V+TTAC9jDqbkLL9q3snz75nVhIiavQL5vxFqobw
	FLslF0FIVXv
X-Received: by 2002:a17:907:1ca1:b0:c33:923b:ad51 with SMTP id a640c23a62f3a-c56a378b7efmr134223166b.45.1797514655697;
        Thu, 17 Dec 2026 05:37:35 -0800 (PST)
X-Received: by 2002:a17:907:1ca1:b0:c33:923b:ad51 with SMTP id a640c23a62f3a-c56a378b7efmr134221666b.45.1797514655285;
        Thu, 17 Dec 2026 05:37:35 -0800 (PST)
Received: from localhost ([2001:67c:1560:8007::aac:c3b3])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm173064766b.67.2026.12.17.05.37.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:37:34 -0800 (PST)
From: Krystian Kaniewski <krystian.kaniewski@canonical.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Harini T <harini.t@amd.com>,
	Tomas Melin <tomas.melin@vaisala.com>,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: zynqmp: reprogram an implausible calibration at probe
Date: Thu, 17 Dec 2026 14:37:30 +0100
Message-ID: <20261217133733.3580666-1-krystian.kaniewski@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121713091867da8df0@mail.local>
References: <20261217115204.3539127-1-krystian.kaniewski@canonical.com> <2026121713091867da8df0@mail.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_053739_217231_BB5BBCB9 
X-CRM114-Status: GOOD (  17.46  )
X-Spam-Score: -5.4 (-----)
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:09:18PM +0100, Alexandre Belloni wrote:
> And so the question becomes: why aren't you setting the proper
> calibration from userspace instead of encoding policy in the kernel?
> You are going to have to set the time anyway.

The driver already does this at probe: if the register reads 0, it
writes the value from the rtc clock or the calibration property. Before
07dcc6f9c762 it always wrote it. My patch doesn't add anything new, it
just fixes the check, because on this board the register isn't 0 after
a power loss.

Setting the time doesn't fix the calibration. set_time doesn't write
it, and nothing in userspace I know of (timesyncd, chrony, hwclock)
touches the offset. So the RTC keeps running at half speed even after
the time is set, and loses about 30 s per minute until the next sync.

To fix it from userspace, every distro would need a board-specific
script that checks the offset and writes 0 if it looks wrong. That's
the same check, just in a worse place.

I picked 1% because a real calibration only changes the value by a few
ticks, while the garbage we see is about twice the normal value. But
I'm open to a different limit if you have one in mind.

Thanks,
Krystian

