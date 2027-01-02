Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6EA606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 13:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jGN49wfC;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wfmi9NPQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QlaT1ERDl0pomjgJg3f51QJAuN0J4eKpZzIuDwat66o=; b=jGN49wfCbxaAc05Ori/QldTxwe
	qPtFXQxVikJ0CoKlb2/kUdhwqM/YHNbj6+CtUZcVGEmD55jmtOgfwFn4j9ydF4qVzdev6Ihw+8E/H
	JCiUeXqE1cgbVSuECAqET2DS/aHq0l0+RsVrGr6xv6FSnDDnGuwHYMWG3TruMNaJGmmYNlcdVl4ed
	iAtxnMbg4IEqNdlFSBsMxCvIT/+OmnygFZGoQVj3yY0GbtRNx/cuRICS1jLDQV3tLtaMDfkGmsJiL
	MwjmMNiSelHG+zHlbsaCgATU+l12zlUprFyvbRhSuRg7FKd7X7vvaiZuvLXQJY/NQH8PqecaltkHP
	6ENc3wvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjykt-00000002XuU-0UwY;
	Sat, 02 Jan 2027 13:02:43 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjykq-00000002Xti-35Cl
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 13:02:42 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E01441A0334;
	Sat,  2 Jan 2027 13:02:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AC3CC608CC;
	Sat,  2 Jan 2027 13:02:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0329211550051;
	Sat, 02 Jan 2027 14:02:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894957; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=QlaT1ERDl0pomjgJg3f51QJAuN0J4eKpZzIuDwat66o=;
	b=wfmi9NPQYMsbGvA84UFUNibjgW/K+jVbGP9gK84APQdQAlsDtKLPa8njur9kFicO73ZKM6
	n8KzO0d/IDQUalP/Z6KscN7f+LO6gITc7uIN5BQnoI26tYVXK5tcMMND5h8g2jX74IxkOQ
	FZvuKH59iz9MR7O7lMYzB6SI+41IyuuN7E8eg567zn6LJFra7mlB9/Gcm5JER60b9jeyth
	Y1pIfVuGCd1CK9Zo6om7UDMW+gU7YxlOlu4EaeDKGg4g9nuswMFuIT/24X5XJDdGhp1zN5
	zhfpb2qf6Df8Td1j+nd35Zo3nXBMxbTTLH3rp9XneD/iz0HuE4UOWZpbNyMQPw==
Date: Sat, 2 Jan 2027 14:02:34 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: linux-rtc@vger.kernel.org, Rosen Penev <rosenp@gmail.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] rtc: stmp3xxx: use devm_platform_ioremap_resource()
Message-ID: <179889490505.3079238.9669085341843951541.b4-ty@b4>
References: <20261004221327.416323-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261004221327.416323-1-rosenp@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_050240_913832_CB063562 
X-CRM114-Status: UNSURE (   9.27  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 04 Oct 2026 15:13:27 -0700, Rosen Penev wrote:
> Replace the open-coded platform_get_resource() plus devm_ioremap()
> sequence with a single devm_platform_ioremap_resource() call, which folds
> the resource lookup and mapping into one step and returns an ERR_PTR on
> failure, checked with IS_ERR() and propagated via PTR_ERR().
> 
> Move the mapping ahead of the devm_kzalloc() so that an error or deferred
> probe is handled before the rtc_data allocation, avoiding needless work.
> 
> [...]

Applied, thanks!

[1/1] rtc: stmp3xxx: use devm_platform_ioremap_resource()
      https://git.kernel.org/abelloni/c/447d732cf83e

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

