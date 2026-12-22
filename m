Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC5F606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 07:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yiFvw8Pi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXx2tVxT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iG7xYQq72AlE/vxGjqO9J35b+pmYY07veTJtAGtSkQY=; b=yiFvw8Pi71gnVL
	dczRo49cfrKY3+F4C+knXzUb0pqtTUOU2VACkOP/P6K6DCRUnTSee5kyoxvMA6Z5qK/Ya/MiM5S1Z
	7Lqq2U4oymBAuIzM9ZfibsoCPimYY8vUBmwTjxpdYicg2Jn45fk/lTkWhFD8S+b05rxxmrHciJrSz
	aBYoVFRmaET9PvI8jG+dSsr/zVnDbtnV28kws/oo7C07RCFgmWmRHZ/YjY35XnWMQ/EqwjKDRdRq6
	pj9ekdf+/C8vY6felVsYoRNtZaa4W4b5vuwpXytb69gdWA+gRk2xT41dT44zPMyxz2f+H2OjMkIWh
	F3R3b7sKdNRBOdCsezGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuaZ-00000009y2L-3OLY;
	Tue, 22 Dec 2026 07:47:15 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuaX-00000009y1Y-0qKM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 07:47:14 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4f06b3122d6so187534f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 23:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925631; x=1798530431; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iG7xYQq72AlE/vxGjqO9J35b+pmYY07veTJtAGtSkQY=;
        b=OXx2tVxTci90cZQ1es/Ivqf6ABr8P1/bXQFjc/prAnRXYRV4fRvocfsjbPbIgBW1g7
         ylA9ssuiNPamS6LE7cO5gLE+xU5Ff9O4ajqLt/66vIIFjWYdXBIdtRl/Lw6YK8V6Nt0U
         v9WCLMkJsjmmEiI/d0E+3XLR6R+YPCcJZDxkzIwCevTct8rB0akUimK15jXEwwRQ2mVq
         yb5LEDxd5xWim+Dr28lBRnP+tXFl4nbkpXgFbGCymhdjUT5z158CROxpVgA4RhU+dXLt
         bAPe13fGooGTOfSii6QLc5CvARTDD6kvuADXdUj8BGpDMxn8GW5rQCbnGYqRCgmJXuZu
         iKKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925631; x=1798530431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iG7xYQq72AlE/vxGjqO9J35b+pmYY07veTJtAGtSkQY=;
        b=tDA2JSRsLVaYidRbDqDlbDem+Bv5pmJ1H2oeS0wlPgMRL4OmIktRyqpCzkmQwjuf7l
         LOZn7FJ9I4ePzmXK1g+tt8zu20hFGU8MP+sIFhNCm+jhk6NC6S1l1nQC/Hp/WEDxg1Z2
         d76GZ4Z7Ip9Ra0K95/9UH3xmcfWVjOGZMCiXK0wV4XUUkYGVkLTEEmWpL8JIiMX7KNDK
         VX7OWoi54OEfJ6wUhmbqc6e3fZPjI/7H9oz+khd7K4wCREETas1AL3EAqmMRsE42KHWZ
         tRw5lVE3zInKAAxCocdIL2jm1HMULCSfJ2/b5clyNAPMQ8qBeZh0TR9v49aF3G5CW/RY
         bIhw==
X-Forwarded-Encrypted: i=1; AL+hErE0c4GFn4LBG0ap6FGq7QlJo6GizqYMlb6TcGEZqKhInChCIfu756yXY4GuXQtyg19vIzPkkN6wjIs4U75Xzdxz@lists.infradead.org
X-Gm-Message-State: AB4q+uFT5S858WH6i+LKUKtjcN+t5sRvzETcDTkinu/zL3i6K95LFvuJ
	vlzKDvMCzknxAgD7SjDUqM8/LKRt9BHLNEd5U/QYo39C08bOxbX1WXC52oN7QGjzseg=
X-Gm-Gg: AZFdTZdroZ1ME9+32lXvhUNhkAVX3M7XMyEXywrFr5dlk2Fp/O4tIS++DhEQ3JP87kl
	angmxY3HLlW5jU/JLNcDbPg/jY67wEKJ0Iv6IHonztl1xdJ9AJEdbMuwZgBBpFOp0dsuAiasRri
	+9LlFtOOjAwLPjp3iDY5tIcsUHRuIN8B8Uxq9KUPw1i2Md7C+zzeLL+tlm9l8RnDo/SUo5VmfPA
	PkJZUrpR0r2r5cLYpg5ajtFeynVE3jxeE1wmzhRFwG8wVB4sCAfyVF/VU4EHvraGKSpdnU0zrz7
	9wmquSon4PQtrR0aqDObzn0FmDNH9r2kR2drV1LtM1NrzbPJGRcUswtz+8p8aFp9iy3kXN0BL5l
	TiE+w3JZHL69Bo701C3SOo4l0ebOZ6Cq9ZZ7O9ZohR6eZZnbKbZ11frlhvMwfVvJiOXURwiXhpc
	ztq5Q9t0oFJQEMOa194wBZUP4Lg2mdpyrjKlip1raSVHHRB+NzVz9XCjQVZcTzEdaHzW66wSWqS
	hrYEZ7TW+/Ez1ynRKbObrWdrI4OLq4kZLDedTg6lXyirPXuBpMLvwSOvo87XXCUxCucb+kqgclm
	PfSS8C42/oEpPK3+dMIUdW4EMgHxuRG3NE53pR0rXAZfBsqX/mJsJAzDFJ2JVbX+OCDpnQo08jj
	Ncw956ol99DgxTLdc8WB/2WFmeQ==
X-Received: by 2002:a05:6000:2011:b0:4e3:a4e:4370 with SMTP id ffacd0b85a97d-4f00deea025mr1915284f8f.34.1797925630535;
        Mon, 21 Dec 2026 23:47:10 -0800 (PST)
Received: from raspberrypi.tail8df3e9.ts.net ([5.195.128.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm18540519f8f.19.2026.12.21.23.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:47:10 -0800 (PST)
From: Jizon S Arakka <asjizon@gmail.com>
To: asjizon@gmail.com,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] platform/raspberrypi: vchiq: Fix message and reference handling in the char device
Date: Tue, 22 Dec 2026 11:47:03 +0400
Message-Id: <20261222074705.175565-1-asjizon@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <n>
References: <n>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_234713_257431_1D25BDCB 
X-CRM114-Status: GOOD (  13.10  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes in the VCHIQ character device found while reviewing it.

Patch 1: VCHIQ_IOC_AWAIT_COMPLETION releases the message of a
completion and drops the reference held for a CLOSED notification
before it copies the completion to userspace. If that copy fails, the
same completion is handled again later, so the message is released
twice and the reference is dropped twice.

Patch 2: VCHIQ_IOC_DEQUEUE_MESSAGE removes a message from the queue
before checking that it fits in the user buffer. A message that does
not fit, or that cannot be copied, is never released, so its slot
leaks; a too-small buffer also triggers WARN().

Both were found by code review with an AI assistant (Claude); I have
reviewed the changes and the reasoning. They are build tested only
(W=1, arm64 defconfig with VCHIQ_CDEV) on top of mainline (v7.4,
commit c912c0c963de). I have not run them on hardware, so testing on a
Raspberry Pi with the VCHIQ firmware interface would be welcome.

Jizon S Arakka (2):
  platform/raspberrypi: vchiq: Deliver a completion before releasing it
  platform/raspberrypi: vchiq: Do not lose a message in DEQUEUE_MESSAGE

 .../raspberrypi/vchiq-interface/vchiq_dev.c   | 57 +++++++++++++------
 1 file changed, 39 insertions(+), 18 deletions(-)

-- 
2.39.5


