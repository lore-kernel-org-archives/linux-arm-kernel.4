Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4675B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GT3N8gdt;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=dilyn8Bv;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=RVomqQjN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Message-ID:Subject:Cc:To:From:In-Reply-To:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:References:List-Unsubscribe-Post:
	List-Owner; bh=9CSqaV+ByK6u2zlHjojqlpkyGxRL1UtYe9W/BgVdN5M=; b=GT3N8gdtgPHuxF
	oB9XYiHKmj965v4nsDxvheVqadAl/vwuAiIFLiMpuHsNbH5Br6aW2NsdsOqC/FDDCvIkffMq+erAh
	4RrpLkCpULfunqKc7NlTsi2qxD55F3z5tiCQSsaf631kR6/FRa5bspcmne5/Whzuu9FVgk5VGfx//
	gGrf8N5fwuAwbnY9MeYXUZOa27ipi0l8CEFvemM2JoDshljqotYuP3lRCvnGcEJbA1xfMEp5L05k1
	FzGTE7uJXYJTdgyR3bEVPbFi9xmfGYDSCFaM5EGVqBzTAPKe007pMrbxiCcGwSQDcrsQ+C+446Zf9
	55o3uwZppUtTGqUqHFiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAz0-0000000GnUu-1PWO;
	Thu, 17 Dec 2026 12:53:18 +0000
Received: from a48-49.smtp-out.amazonses.com ([54.240.48.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAyk-0000000GnOm-0VVq;
	Thu, 17 Dec 2026 12:53:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797511979;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=9CSqaV+ByK6u2zlHjojqlpkyGxRL1UtYe9W/BgVdN5M=;
	b=dilyn8BvxQtOyzCdNrZsYJPzzPqaCNSDLafG0YhZfz6Y319sh3YGe/fe9PANDNo8
	SBjMzkes8zWfYt9q4DkfU9JDv22W7/8Sts0xUTvVTmd6PTFWAKT8pOXWwmNpuuI2eRI
	pKIll/SilRo7l3oOqdjBgyW3CmIpO7GWxgEMN8pA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797511979;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=9CSqaV+ByK6u2zlHjojqlpkyGxRL1UtYe9W/BgVdN5M=;
	b=RVomqQjNn3jPGJcGH+cozzF62xXINI6FUPUAJ+HLO0CxCT4gPf+dkjBa48ghTa2F
	CtCS8GlCqu/N46/PkInnIdKHnK96HYMqZy4sZd2Ntql9jo06NWgGTHUlML/RQ3JVHx6
	sTX3+oXsKCyZPso5kuTXGfWcPFkIhzsFh6fI1G3w=
In-Reply-To: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, conor@kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, shawn.lin@rock-chips.com, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a2841020e2-34425869-1440-4c4d-90d6-2d80be2bcd80-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 12:52:59 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.17-54.240.48.49
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045302_252891_CD6FABB2 
X-CRM114-Status: UNSURE (   8.90  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 01:00:03PM +0100, Heiko Stuebner wrote:
> I _think_ this could also be one of these cases, where just an existing
> thing was copied.

Hi Heiko,

Thanks, that's a fair point.

I looked a bit further into the history of the board. XiGuaPi appears
to be a community-driven DIY hardware project in China, originally
offered through small group buys [1]. There may not be a conventional
company or commercial brand behind it.

One possible explanation for the =
name is that the organizer's online
handle contains "=E5=8A=AA=E5=8A=9B" =
(Nu Li in Mandarin), whose initials are "NL".
The same name also appears in=
 the project's official QQ group (a
Chinese messaging platform), where the =
firmware repository [2] was
shared as the official source.

This is only a possible explanation, though, and I haven't been able
to confirm the origin of the name directly.

The NLnet name dates back to =
the original board support in April 2023
[3]. I'd prefer to retain the =
existing compatible for consistency with
downstream users, provided the =
prefix is appropriate.

Given the community-driven nature of this project, =
how would you
suggest we handle the vendor prefix in this case?

Thanks,
Arthur

[1] https://www.right.com.cn/forum/thread-8302811-1-1.html
[2] https://github.com/6ang996/lede/tree/rk356x-xgp_support
[3] https://github.com/6ang996/lede/commit/55e5e8244f668e983ece3891b2c6d29a=
abd02922

