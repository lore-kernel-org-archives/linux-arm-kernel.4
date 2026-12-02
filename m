Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE830606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 02:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JYKIUs0q;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eanz31hP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T419/zSFQlr0yX1HqbJseGqVC0x2sMW5k5JUHCmmcFg=; b=JYKIUs0qHLWBMpXTYDyxO30glK
	RYkySYJE5OG64VApYPJVVokT+j4U8cqmo8YCJpjk/O9oL5+86CA07xgXLj7GdoS3eCy9rfly/fwz/
	xPoKao6/MJH+NMKguqx6pF7pgBumdSTrKbcjFjp0nhDuWoNRHoH/oB26PlQStjLRRQ8uIPdLlk6Yx
	m6WfRPeLY2mHVmXNvSs3J5jJgh1y+xZd++wlLC/kQkTrrYyFJ2ZCtryCsz8oGtfqQo88+rPpF/mMl
	pCbzRwQFIvA+5Xfsm9hafxKyc0avw4l4bOe20+5raAmZ5P+576sXX3BQcMYHhThDMlr6YTXSO7uMO
	q+dOg6Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZpt-00000009w2s-3rOs;
	Wed, 02 Dec 2026 02:12:45 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZpq-00000009w2N-06yS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 02:12:43 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so5382115a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 18:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796177561; x=1796782361; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T419/zSFQlr0yX1HqbJseGqVC0x2sMW5k5JUHCmmcFg=;
        b=eanz31hPh9NaQ66e22WM8Are3ygFeQspC97RZU9HpPBf98wUU8sfmdEk4y4WlGYkSi
         UpV4i0zXMRKzo6ZG0d4K+1+mLcuGRNWGIkJK+HtgOZX7wQv0YUly8wwkIP7BZ7m0UawM
         x7DOjpo+SAlQDHmbf711OCtQrC1yJbsPWFPIl4mDf0L/fzDPRUw5S0ZPSOBKbhLBf89W
         8drCUz1Ul/Fj1p9l9cLFNwBKGr6TzVkU+cXBQH1+baJvSuqT94+Z2X/LG2ac1esmAWHS
         mSmh65Ree1A85WrkHKr7tX1mhQ7oWGlXCywYgU76JFwwclxBXgNMkKYz2ulSmZ3erqjz
         6qoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796177561; x=1796782361;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T419/zSFQlr0yX1HqbJseGqVC0x2sMW5k5JUHCmmcFg=;
        b=Ygo0Dv/qN2TeOD0U0xk75wIYbSboFBIljBX1ZYAVyo0Ypn2HtUVll5TQC1vRPYDL5z
         T3yHCcUPCXpwaevto4zSxxHDr5wQjsghfv3fpBp7xQCDTQ1B7KC5n26ZeK1KSMccIvfj
         uE2/guKwq5EvTDXnpqmkXacsxfZLcICFl0ZsJBejO7O6E6MFpP1iSda8AUfYGimG/bX4
         TJF3JlOyPTGW0Luaacoh6k1gmNA0NxyQct9PS4edkujM6QhSem04JK4X60OxFlauTK7V
         0XHRyyTcKLtWzUry5p9rfoIMyZW/1H8Yh8zixfIRPIF0niBALNq/X2jnqmQ/IHFrILGM
         afUg==
X-Forwarded-Encrypted: i=1; AL+hErFq9un6g9rjkam9Ee8WEUlfrnB/OzRui8bMKQi2wfIYPR2u2J+1ClLVYYILlKK0m+SrIdh66jIgn8mcVgpV0wSU@lists.infradead.org
X-Gm-Message-State: APuU4Z8K3bAsoGwkcoaiOARCHnRwjtzBnoaztv7zLm6MR8IQC1vGI32f
	YLXQCzeRvbPv1b759f+d6WRxxtQSOsVMq2yNlPMOIy8RTYtdMXWC1Wh8OzoNT2mKduc=
X-Gm-Gg: AZFdTZcsDLCXMyJddUAxLheNfALcvIrNkqv1OZpEStkI7fOs4cJk2mxi/4A66Ae/tKX
	MU0js5fX6jnDCMsy6RnpbTvAnVQF73/DW6/kJtRX1mkC6N4p0o6OdxKpvgFyYynw7XQ7x66606P
	ysbnpagheMLr08+4McJX2ZR5TXb+fWF4lhfefH8rfDK+BsQ2gajuRoEKmfH5DMQtFcAx6d3U/OO
	dTpW5CZKIETLtxBDffQUw99ZzMppZ+SNi7GSegNaLB6fs7azTjpiB7xf1q0rgitysydXP5XCzus
	EUmR/nqayW7BmYnoqT1hl6w6DxVopBMpWZ5oJAk5YoDCZe485gvV3utCbXTAa4IrYbWk7g/qSdE
	dfSC9AL3nWzXUwSfKMsyJXpQ8rRYqKiHuJtR6ci1hFmlpup9RsDJ8FE8oln5RGkLVO9xWvwFwfh
	5zVMccxCLikMa8qtBNkXDnB8424Vhgv4d/NvWoCn/xLEEqulmFwU4FPmqXp/j/NHxLX92KGOLPP
	1bPh3Pb9OtaCLalD9ZzvzU+vKr8oU/AFN16KzCHF82YCYgpa6ob1cb/iEMGHqUTE0RulenoVQBi
	xEGWLKCGoOL8kon3zIb8sKHxNQ==
X-Received: by 2002:a17:90a:d2cf:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b41c7abf82mr40505617a91.8.1796177560961;
        Tue, 01 Dec 2026 18:12:40 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5210be133sm28548899a91.11.2026.12.01.18.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:12:40 -0800 (PST)
Date: Tue, 01 Dec 2026 18:12:39 -0800
Message-ID: <20261201181239.f00ecd55d127@baylibre.com>
From: Kevin Hilman <khilman@baylibre.com>
To: "Kochidanadu, Scaria" <s-kochidanadu@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: Maulik Shah <maulik.shah@oss.qualcomm.com>, linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v2] cpuidle: psci: Allow domain idle states in s2idle for all CPU idle states
In-Reply-To: <3d3924f2-9fd0-4ca9-acc4-aa82bfb2f6e5@ti.com>
References: <20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com> <3d3924f2-9fd0-4ca9-acc4-aa82bfb2f6e5@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_181242_066619_F0446018 
X-CRM114-Status: GOOD (  12.33  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Kochidanadu, Scaria" <s-kochidanadu@ti.com> writes:

[...]

> The cpuidle and genpd governor select a domain state considering the
> next timer event and predicted idle duration.
> This does not necessarily guarantee that the composite cluster state
> selected is compatible with the CPU idle state
> requested by the participating CPUs. Should'nt the firmware act as the
> final arbitrator, rejecting composite states
> that are inconsistent with the overall system state?
>
> Thus I believe domain-aware callbacks could also be enabled for shallow
> CPU state in the regular idle path.

Possibly, but I intentionally left the regular idle path out of v2
because it's a lot more complicated, and I don't want it to be a
dependency on the s2idle part working.

While I agree that the firmware *should* act as the final arbitrator and
reject states that are inconsistent, I have very large doubts that
firmware does this today, and how we could be sure it does, so it's not
something that is safe to assume.

Kevin

