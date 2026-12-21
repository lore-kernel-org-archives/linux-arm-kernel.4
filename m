Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E74606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 01:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zN8L/Eg0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cwz6OwLW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QX6iO5mdL5ZO7KePESa+J+ut+ad2pNNaLdKgGeBiTXw=; b=zN8L/Eg0BDv3XctLeqPHNRtGa0
	g7xmoh/z7BWhMiWJ7mwkkDOthij2SIQ9bQP+pBjBiXebOqLWBRaj9eb69BenLbg1uh1f0Z/QyOzJH
	9jcsHjDuFWcGBinfAh7Iahdu3MG0z3OsTY/NPXeKFpep/PCAMvNnRPVl5g0IxczfZ22387lMYVJBe
	do7BlFzixrDW0Ypeu4VgKWFK9midpbmiT1lOu5f9BSTOHYUsMmpxRPPdKWw71s6C9wTH4NsHA1pjp
	gyeWDCTpaUUeNCTVlNWZ76pSzTY0XP4MoIHXbXAROoPZ0w2LNFSySN6ZW5436apvGHwt3q/nurgUa
	URluAcmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfS6O-000000071ha-0AMI;
	Mon, 21 Dec 2026 01:22:12 +0000
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfS6L-000000071gd-45fI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 01:22:11 +0000
Received: by mail-qk1-x734.google.com with SMTP id af79cd13be357-952e66f8555so109858785a.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 17:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816129; x=1798420929; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QX6iO5mdL5ZO7KePESa+J+ut+ad2pNNaLdKgGeBiTXw=;
        b=Cwz6OwLWtJ/R8XQFD3s4G5fczlQLG+NqTH4dmBBEgryR40/0t70J/FMBXnULmiAcCn
         7Ng8OHDkwYPerZQEW+cPRM52LgY3YJ7oiQ8nrdlA3gHTWYCrWAjchSM0PJs9DFgxWfS0
         FwlAj6lkvxWRH5suOkdL3/xQVmF2ZXhEDgFp9Q7JQFzRmDZOW741CiM6BpXkVfxPakhz
         d9cZjpmCtTi00tECeoO83aBwFVvZmuyD+OOJ2elOgpeb3+I9Vh1qTdF3GWdu+946cRGt
         QaM3kJm5A05knrurfVlRaZQ6JpW7MX52CssHcbX5LY93G4YZbNM6BzEr9AvV/ib7ivAU
         lxyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816129; x=1798420929;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QX6iO5mdL5ZO7KePESa+J+ut+ad2pNNaLdKgGeBiTXw=;
        b=jrgS4ehW14CDqkZQaoRJkJHoREgNz2yiSCo5fXFFdYqrrUIonJKMkk8oPdeHJUlIKl
         7wJ1OU9rZSctkBQF02DUL18pucBdcNT2c1+sq/2iLjxuVcB2MpaBwAkrFkpcYX0Xc5II
         CGppztf7SRyOdGQ2ChZUBGOQ/+SwxVgBhPUIe5vgFFSeyvkKRhdmwlq+mlzKJmvCZQWg
         //CE0olukshgL1YGt26URzDjJRSel/7VX+stbye8cn703AOh5VIW6jJToaQASkP/C7Sl
         qV9/P3+QuvvkfIQj/pZSdD5bTcMTAYQj5L9w45FcMROPIOLM9wTIyakeY2Eo9zs2cTEk
         IcbQ==
X-Forwarded-Encrypted: i=1; AL+hErEfwLC12M34CmBYluF49X9X6NSvV0OYgbJWOLIBDtlH4NRmukS0CDq/p/izYI95ek2oAODcqalwnbY5qozIoEdc@lists.infradead.org
X-Gm-Message-State: AB4q+uG60OWVHpibX+hUn99Xx8NScCsN95k0LWOAgFICSi2pv8+s7yS4
	DSMBqHWnK/PH9EKEFy7DJ+KbYvgA7gKYvik2E8PJNr3hcyW+zT3Knaxq
X-Gm-Gg: AZFdTZfInKicxc8dRNRCStJq52QYm5UzZrhY4eWcL7YSTgo7kzzUVZlf9VCCcvFelis
	ZyDxQZPONPnyfqmaOhuW1je8tai20hEaIX/Te1EaSOmpvbvzI+svALW836zzI2RmqK8PlkdKWzZ
	onD6qezI6MP5kFLH9lMnZ3Zm4TWBtjMhAW4KdUzhHZrUlH3UCMiounVLKRHt7R6ZKOLkH+i+Cnp
	aaJJRnxNHBdIn1jhEDBiPZ2AqggU7tLv1eJjz6dodn4vQbgdH8nI4+OfFuLxILds2xLXF53dP5Y
	ZqA6YlP2WCZ3S+D/geI97w3urIndYdVzs3qWRSP2oIygNHe/sFzHkIF2l3E/fGYRqigHxcJJpuf
	2MagKkyF7ydetd0rKc7nB4zXMn6EQg5oHJGSOOlJlwnWzun9qw9fOebLsWB6iJZpCQdZdb3BXOk
	pcWFhqaGvKE82rvTNfusqIgG5DN73UQzYMoLDs2CFXBM06CvF0puH3+UTRzvePeKHguLPy+mgqe
	smYCdKo442Jkgt7O3xNUjz7GBcUXeWm67m+r/GiO0XilRm1193NPXBepeCUnTz/m2DpJvNU6nt7
	r9Ma56Tl///WfmirKdF6Z65kfXRyJn8Gi8RCYr5eNk3+tE79zhY2ntnZ7jwpG0p8jO92IoW5k+b
	VGMeyCkcfq6rVNj7yW3T6YjXxCQJXvg==
X-Received: by 2002:a05:620a:458a:b0:954:1230:ead4 with SMTP id af79cd13be357-9541230ed42mr371375485a.17.1797816128718;
        Sun, 20 Dec 2026 17:22:08 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm334571285a.33.2026.12.20.17.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:22:08 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 0/2] media: stm32: dcmi: Fix two races
Date: Mon, 21 Dec 2026 01:21:54 +0000
Message-ID: <20261221012201.22580-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_172210_037913_C6779DC3 
X-CRM114-Status: UNSURE (   6.15  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

Patch 1 makes stop_streaming wait for the irq thread before returning
buffers. Patch 2 sets up the source subdev and format state under
dcmi->lock, so an open() or ioctl in between no longer sees a NULL
subdev. The patches are independent.

Found by static analysis and checked against the source. All patches
are compile-tested only.

  media: stm32: dcmi: wait for the irq thread before returning buffers
  media: stm32: dcmi: take dcmi->lock in dcmi_graph_notify_complete()

