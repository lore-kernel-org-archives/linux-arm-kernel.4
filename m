Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBEA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LmCI6dhS;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pNGcYwM2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Date:Message-ID:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4yPEHpYAU1V6JHBEZDZOr/FAYguEwEM/NjgKK+XFSCA=; b=LmCI6dhSCM1ejHfyPxffXXZdUM
	5EiuLzQoWUmp4nfpG7LdnB7pWJ7droqQPig1XHUgh2TH/YrzTsGtOvDxrtdKO9WLDkYK359aibFHr
	xNo3pI7ph17qjOKiTWQ5JuPXGSQJrQCuVMBEv2UwlHL8jumV4zIOvwAlCsA8YEJDpkvnTwSY8IQqC
	l256Nzs3bTzJgEXgVxTi6kfB4a/lX24d0FjWVjbGeef9h28OKC4eLV3HNpiOiQ9f6EXQSrEXJjDQ1
	r4HY5H03dZxxchReTSw0Il0pQHhBeGJmPuVCrMpF8vp4fAXtkWNTj26hQvDCxpqI1UdnR/oBNarso
	RS2QqweA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEHr-00000002Rln-1ztc;
	Sat, 12 Dec 2026 04:00:43 +0000
Received: from mail-pj1-x1046.google.com ([2607:f8b0:4864:20::1046])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEHo-00000002RlO-3wiW
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:00:42 +0000
Received: by mail-pj1-x1046.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso1875884a91.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 20:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797048039; x=1797652839; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4yPEHpYAU1V6JHBEZDZOr/FAYguEwEM/NjgKK+XFSCA=;
        b=pNGcYwM2LzoLTnCBtqFSBF4d1C/xJEkdbVjKANyEwT24vR46ZW0Wbr9xqTPZstduNY
         Z9qXpeaFAu4WA78ylceGr746ZNtoE9/5bNwd+zJsZwywTGOcdYgS25SenucbAUQDS8WT
         G0T3bkELHxmzGt9aYQPBiKoDgntLuxAX3dTxO2LteBaTrF543w3UsGY3J55FhDZy29y0
         Zjydvrxgw2Ipr9uKEqforU9gITLiMMSpigFeifcbfKVUBl5ms4QgYyxQH2nNs6aQP9KU
         R4eeons82OUSLtlBWvCLTPwNG8SKKFdHTKKQfbqUwMjmTcAPccFOOZSjUZMOFUSV/bVt
         4FLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797048039; x=1797652839;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yPEHpYAU1V6JHBEZDZOr/FAYguEwEM/NjgKK+XFSCA=;
        b=O+NNHOnkC8g86VFS1CkE9/jU00+Z3NSWWOx1RE4q7vPPjdN0OUHZiiK8HmqEPMXnCD
         bVtvGIO1hj6ezPYb1W3YCkRqvc/KwQiEXxWYbwxi6TGKHJSDRHMkWodxR8jE25uRSOsw
         +YYgNCknWmWh6X0Vefivp7yXCai3BgHbzG8MAu7GUfkDT7mzIb3V2Q5Id8kArYqqa+RL
         aYlCBIo0xqGq97qRLSUWBh6ju8eoS6USPl7yyfbMrssbUQjIFgWt5R24LRDwnDTYnLuu
         x8jIwAZrpc7imxm1G3J8/64w5zp/Au2KO+I69cANi5ZdapKCo1p1275IAJxZNo4myIZH
         b8iw==
X-Forwarded-Encrypted: i=1; AL+hErELT7u1hUhZx1ocdDSSxp2eyi+V4uwfsDipb0Vo81vLfUn2EYfRBzItrMtIAyJVVfJc4NzmyoKozmCBA/8O0UXv@lists.infradead.org
X-Gm-Message-State: AB4q+uGjg6Ipi8Bqi/fSdQIw4xaZOkidljASMN09XoC/5kVgUOBgS5M4
	PL7jx3PUrsoDtR5xPabiwfLCLfMJ0TqHfWau9/H/D61uYjZtOk/31TdKTXL9xpm9mjm3H0wfR8C
	zMmzoLDNL+MoL9q2/yCj5rw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: from pjyt4.prod.google.com ([2002:a17:90a:e504:b0:3b4:3d61:7517])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1646:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b8ba7e28a7mr4245052a91.48.1797048038853;
 Fri, 11 Dec 2026 20:00:38 -0800 (PST)
In-Reply-To: <sashiko-outbox-264408@kernel.org>
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com> <sashiko-outbox-264408@kernel.org>
Message-ID: <18f065ab8afd178a.3137322e31362e3134372e313234.1f41ed.0000sendgmr@google.com>
Date: Sat, 12 Dec 2026 04:00:38 +0000
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Leo Yan <leo.yan@arm.com>, 
	James Clark <james.clark@linaro.org>, Mike Leach <mike.leach@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: sashiko-bot@kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_200041_150731_E003D744 
X-CRM114-Status: GOOD (  13.11  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 07:28:49PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can tmc_shutdown() and tmc_disable_ets_sink() disable and disclaim the
> ETS device twice during kexec?
>
> tmc_shutdown() calls tmc_ets_disable_hw(), clearing the self-hosted
> claim tag while leaving csdev->mode as CS_MODE_SYSFS.  During arm64
> kexec, device_shutdown() runs before machine_shutdown() offlines
> secondary CPUs via coresight_dying_cpu() -> tmc_disable_ets_sink().
>
> tmc_disable_ets_sink() then calls tmc_ets_disable_hw() again, even if
> csdev->mode were already CS_MODE_DISABLED.  The second
> coresight_disclaim_device() hits dev_WARN_ONCE("External agent took
> claim tag") in coresight_disclaim_device_unlocked().
>
> Setting csdev->mode to CS_MODE_DISABLED in tmc_shutdown() and skipping
> the hardware disable in tmc_disable_ets_sink() when already disabled
> would avoid the double disclaim.

Hi Suzuki, Leo, James,

I verified this Sashiko report and it is a real issue during arm64
kexec: device_shutdown() -> tmc_shutdown() runs before
machine_shutdown() offlines secondary CPUs via coresight_dying_cpu().

Fixing this cleanly for ETS requires both setting CS_MODE_DISABLED in
tmc_shutdown() (skipping the second hardware disable in
tmc_disable_ets_sink()) and tracking a shutdown flag in tmc_drvdata so
concurrent enables on still-online CPUs cannot re-enable the sink after
tmc_shutdown().

While auditing this path, I noticed ETR appears to have the same
pre-existing issue in tmc_shutdown(), where subsequent CPU offline can
re-enter tmc_disable_etr_sink() (and tmc_update_etr_buffer() in perf
mode) after tmc_etr_disable_hw() has already disclaimed the device and
cleared drvdata->etr_buf.

Would you prefer that I:
1. Keep this series scoped to ETS only in v2 (fixing the shutdown path
   for ETS) and send a separate fix patch for ETR, or
2. Include the ETR shutdown fix as a preceding patch in v2?

Thanks,
Eric

