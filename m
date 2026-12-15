Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF7F606A324
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BTlV/MzR;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MuKXmHnc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Date:Message-ID:References:Mime-Version:In-Reply-To:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DzXWrjSHL+jnN6pL1O+3AgSXg8f3Af1rP0fM2TuPUgI=; b=BTlV/MzR1sAA8XnT9UtLDfOT6A
	lXOnbNARF1E2Q0hk3gTssJCz+mdRQGD5gt7LLNwl90eINw3FJ2RzKixFV3V0gjl1QP+jqM33Vo9gO
	QEez9VY5GuMmW8/j48gjOHtVSV6DoK7tBilSD7axhVc98JKiP6pnn8VbbSEYTnJyjQlKRgGfg1DIL
	Li9d2qFUPSBOblke0oH6xFB6RjP5hd8DT/I3J2+nXk2WYDaHGnNfrA44gVaJelbkQBF3XMtynVi/Q
	3Uzu7gudk1D/3CaDerIf00yC3qWylt8nopiPm4aAuQzfPfaMJDgftmLaQ8l3vXmPjoX3YzE4pAtX6
	4iVBRIVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSU7-0000000Ac1P-25dn;
	Tue, 15 Dec 2026 13:22:27 +0000
Received: from mail-pl1-x645.google.com ([2607:f8b0:4864:20::645])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSU4-0000000Ac0f-3UGW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 13:22:26 +0000
Received: by mail-pl1-x645.google.com with SMTP id d9443c01a7336-2f4fa9a6f47so12082065ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 05:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340943; x=1797945743; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :mime-version:in-reply-to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DzXWrjSHL+jnN6pL1O+3AgSXg8f3Af1rP0fM2TuPUgI=;
        b=MuKXmHnc5ZoS55thVW37Y8JsuXddPhkqQuP4dtepqNyiDcgwQYd4xVPJi64a3klNkC
         3qIwJxXNN/4rd1cuiTmbj7EpO2ZQfGXcLNy7mTylTqbKUIWGC9o6Sin2k4f/dpbAaHYZ
         +u9PWPwv2qeYNtLBg0jcMjCQtCsTLxUv4xjArUz7DNfbzHMr7oosbGPy8xMpQs4nhq5G
         G2Nm39RE1wRsJUFErm6d1b2eItRSwJ6dkVKpKJiRpvr+115xRVaH8LS1KN55Dd6CNUMc
         198i1UYNsGNhEIgNDgJebwbut2xzeTn6Dh6MQ+RrdhVe2ySe6p0smMcPUjFb+/by+dME
         k7GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340943; x=1797945743;
        h=content-type:cc:to:from:subject:date:message-id:references
         :mime-version:in-reply-to:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzXWrjSHL+jnN6pL1O+3AgSXg8f3Af1rP0fM2TuPUgI=;
        b=lImpk4SjlGpxu/nFDyrhYuD+RXuAwIernyT84dNjh5t/1g04XOCqUW0+VMRb6so1+W
         cVZEv5LPqfcKixG2AB95unjHf0GWDU+8cbcxJvBQOkEzFGa3BWzIm/uEwXWi05Xkq8HI
         3yq3wtcKxArMdGlgVQHubpWYW7K5pZeQZ+IVEyBx8cRglHYv6srYw/zl67boXQX2MwyM
         YGE9CSOJuRsKcgFdBwSh6x2qwuBRSV6IfGHOkCs24uM7AnwM5UOLJQS6FlM7YZby6+ff
         IhIalZbV5QVx6hSXhbHmCdVGzHYk700uUyJDVYs6qMMfhUhyi+qE+5Hv2tClBAwzisY0
         qa6Q==
X-Forwarded-Encrypted: i=1; AL+hErFa3ekiUZzwnOhif5tPaxQkl0HSeiNVyJ+/472mN/y2zl2msYrKbe139EullHmT3EO72SAOof/wjopt4fImH+yn@lists.infradead.org
X-Gm-Message-State: AB4q+uFc1OcULGqgnjQ/J6umLM9At7GwijwRk5PtilxOeOBSmTQN1w5d
	kf6TUDTzXszs2tOWlgj7cSCgn7KkFuautTukS9NzpWFvSEytp+clXMctEUCPqZ3lQqo701ZVAQI
	LDQ0FC8BDFvwApqyRPVr20g==
X-Received: from plnx12.prod.google.com ([2002:a17:902:820c:b0:2e9:5b68:4b7d])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:3c6e:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f5049ff0d7mr21749785ad.41.1797340943149;
 Tue, 15 Dec 2026 05:22:23 -0800 (PST)
In-Reply-To: <9b870969-d68f-4be5-8cf0-0e2ca12a5413@linaro.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com> <9b870969-d68f-4be5-8cf0-0e2ca12a5413@linaro.org>
Message-ID: <18f17010a3ed2b9a.3137322e31362e3134372e313234.2e0add.0000sendgmr@google.com>
Date: Tue, 15 Dec 2026 13:22:23 +0000
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
From: Eric Chan <ericchancf@google.com>
To: James Clark <james.clark@linaro.org>
Cc: Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_052224_899195_DA7D6E4F 
X-CRM114-Status: GOOD (  12.73  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:06:36AM +0000, James Clark wrote:
> Can we extract out a function for this into tmc-core? There are 3 copies 
> now of the same thing at the end of every device's enable function.
...
> Minor nit, but you can use the new guard() thing and avoid the goto and 
> unlock.
...
> Ditto. The rest LGTM though.

Hi James,

Thanks for the review! I've addressed your feedback in v2:
- Extracted the common sink enable sequence (TMC_FFCR, TMC_TRG,
  tmc_enable_hw()) for ETB/ETR/ETS into tmc_enable_hw_sink() in
  coresight-tmc-core.c (left ETF link mode as-is since it uses a
  different FFCR and TMC_BUFWM).
- Converted tmc_enable_ets_sink_sysfs() and tmc_disable_ets_sink() to
  use guard()/scoped_guard(raw_spinlock_irqsave). Happy to follow up
  with a separate patch to convert the other TMC files as well if
  you'd like.

Thanks,
Eric

