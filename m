Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9176A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 20:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yUGu9RX9;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dUYVRF/j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QBNDKaYA79i4awbeOxLv7kEgbZgiM+U3+qzYO+Y+0dI=; b=yUGu9RX9mxiv4qf7GzgO7lh6ze
	8KyQtWKWGB+5cD00Il5eng7U4A6SsadWyIDwRQFedgurpR6JcIvi4e39Vp6Pd+YTXgygHcu6CkeYf
	t7FuECaQCgOQ9ht8iGjDLXH3HeYd0Xq9Siq7+6RSZ9h4D6Hdv2Cmf21WLeBdaVZDj1Z6pC8Q5J00y
	4qA+TOhDTj7FyHmhdQsY6K90Me600HCs+U/wDzWDThaEVojwLAlIOd5ttmH/bzTfshiNemP/F7L4d
	cVIayQRpUuYYpvgsnK8u7C0+39D7+lC9wWdEO7HG3XN4ub48bY2MG1HL6cMADtQw+RuWoXEwq57U1
	W5jUYRFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZ1h-0000000BXuA-1dXM;
	Tue, 15 Dec 2026 20:21:33 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZ1e-0000000BXtC-2ti9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 20:21:32 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so596906a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797366090; x=1797970890; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBNDKaYA79i4awbeOxLv7kEgbZgiM+U3+qzYO+Y+0dI=;
        b=dUYVRF/jir3WJ36tgsjbJuggUnlTPe5jq44SrcWnTDfyQim5kUalZQjhFwqdH+y+/n
         y4M1eQeSeASyCWWA3voj0r6K/5iGPvCS6Y3s5b7tES2A/ZcWXhBsmw5dmeyRLhtsOCKr
         gWefumxZ3Kj1CqQrCV8/x6FvxUnwCQfqe69g2kShfDYO8ULVYYBdm/qGRi5z/Gwwjo11
         QgBJ3OCa2+WopFH8kDt3o5UH7a3QkFND2aQX6C0O8HUm8VQv3dCsauO1EctfrATZd55w
         Vbv0kwyvosUEduvm5TWjtw+h1hWN4uk+8FdWUc1Avf9//b8Afcx5dKIC+ujIb3s3mZJe
         kUkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366090; x=1797970890;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QBNDKaYA79i4awbeOxLv7kEgbZgiM+U3+qzYO+Y+0dI=;
        b=obcjXjdIrjHwCD6smdDH84GzDreBg6k/sp2007CsucgLPbwjiCMYfIM1qNMfEgiMF3
         nnpW1gD504/TcmYOksBq60bvkYYr3P+OsG4u6dc2pHixS+lLIL1VPqOOQC6P9VwYVu+D
         U+xjAaEWlbNG/XMf2dc2pBcpm/D1C/ws2Iph5rNvxUY9z+1lVEEK2FGQnCvdtT40az9A
         3ZlMtJVYZWyD2B+nB04EUp3IW0x6A6VtDPbK2DpPg/M0cc3s6AdAJcodtNE1jztCBctZ
         8kSMVfGmYPjbwRfCUuNgGlpuQqabefD8KhfSLAmqB4ufif9oiwluEOUaqfcxK1HhW2OR
         ksXw==
X-Forwarded-Encrypted: i=1; AL+hErFoPFcl6K+eyKFLvwPtw6dbeERbbp9+oC4I+TAWULBRK0JFDprr1FRxBMBgYBDUCsSk5h8Pbf4RmT4vy07oFwaM@lists.infradead.org
X-Gm-Message-State: AB4q+uHBCXbgVCEBW1gS8+E57PaSHEf8VM5RPyflUI97Qr3U/LbKMRRo
	ul32ODTw0va7WoVmjLGikhsgACNXCOxmm3V8TBuX3NTV4ssjh8UfOSW07wSPArN83Zg=
X-Gm-Gg: AZFdTZfs2Mypkv0yfKnvblmtTDVmdQkUUi1h9hFqUpa24/xoJhYTcnnIAbw2z6FkjeC
	resIfoe40tI+EPQUlRWNVqSOgbNXOirM0L2s7ly/GkipSILJuyWROK93Px97+tBj9+QdW9UR7Ia
	UeN/xOuSKk7cQy1cAnvzxoMmGaUj2iJcMU6bJF/3sneb8zKKbtBwkhdOIoujkjTqjzmeLUm9woB
	8zta41i9iUS1dDAyDKYTor6Xs5g/qLaBL9uwC/zyJZfArss26iuOEzG3htsUtl+GZHhShv+ucPb
	A8E+QHqMKoUDrShFnEBEduAHF3eAlsyI+TB48ZD/2NYCIRcKj6kGj8XwIm5SSAjw38dlwUBStUX
	e4zAxyyWSWnT788QedjMy5GfBtiKI473Xmc8xZHem0ht1OYrMp62KggC143sNIaSRHsinmpCoXU
	aq0+O9zjkCn3s+f7irvi0+S1nus6Mm9XOp1JWldKPTWwDJ2k0FsGmM9Xm2Eaz2nzGaqSEDCmFtW
	Ior0NpyZdCSBEbzU+9eaC+shLEsf1TWldfhtNXccdKHTvF/cvozKlhZzylM2lXIxixnppStpUBa
	ttBd8drEaKhVPSoj8i3NzEus8R1Fcq1I3JOtkMt8O8C99dE=
X-Received: by 2002:a05:6372:4584:b0:3eb:affa:32c9 with SMTP id adf61e73a8af0-428585ff141mr48200637.0.1797366089648;
        Tue, 15 Dec 2026 12:21:29 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce3dae66eaesm244496a12.8.2026.12.15.12.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:21:29 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Ulf Hansson <ulfh@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Christian Loehle <christian.loehle@arm.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: Scaria Kochidanadu <s-kochidanadu@ti.com>,
 Maulik Shah <maulik.shah@oss.qualcomm.com>, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v2] cpuidle: psci: Allow domain idle states in s2idle for
 all CPU idle states
In-Reply-To: <20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com>
References: <20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com>
Date: Tue, 15 Dec 2026 12:21:28 -0800
Message-ID: <7h7bhal2gn.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_122130_733981_9331CA90 
X-CRM114-Status: GOOD (  12.34  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulf,

In the v1 discussion, you pointed out that genpd needs to know about the
per-CPU idle states, since it can otherwise select a domain idle state
that doesn't fit the state of the CPUs below it.

While testing this v2 on a TI AM62L, I was able to reproduce that. When
the CPU's power-down state is disabled through sysfs, or excluded by the
QoS limit while a domain state is not, the CPUs only enter a retention
state in s2idle, but genpd still selects a power-off domain state above
them.

In OSI mode, the TI firmware rejects this state, so this series still
works as expected.  However, s2idle keeps retrying it until wakeup so
there is lots of wasted cycles repeatedly attemping a PSCI state that
the firmware rejects.

To address that, I've posted a separate series that lets genpd know
which domain idle states keep the power, and which devices (here, CPUs)
are suspended in retention, and limits the domains above them to
retention states:

  https://lore.kernel.org/r/20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com

There's no build dependency between the two, but the new series keeps
this patch from hitting the case above. It's also a first step towards
making genpd aware of the per-CPU idle states, limited to s2idle for
now, like this patch.

Feedback on both would be appreciated.

Kevin


