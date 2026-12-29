Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCD2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 00:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mb2jetYQ;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yVHlRWM/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q8D8x+vLnE4LNQcltb/6YuOOGVxnFmnN6rx6URPbS2o=; b=mb2jetYQr52qIZxwMdlpTfzpCq
	QlFB4YBn1NDS74CCkaW2e9S7E79PctN0RhpIOMl2R5QxlQs7dGZqu2H9JU2pGGsXiEDoXXutA5eTm
	UStxCxIOdvTJS+RCoREmXO7a5fmzh5chpPlNSsEvwVbpCyrLfV0AZZm5p9od6lWrky94gZ6Dk3X1C
	Al335ctpkenyHMzUk138IMgQwOCyQqGbbD9w0q1+TXwqzpK1afBPWMBfZy01XVx6vMgrn92MWmptu
	YtieG0YnwUjsqUonWZACuZFDhMipOU6l+e0B3m6gRrd/E6mPPsqjDxwbfcJFZ6WYtF2zJ/GhcguwH
	04tZ1WkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLBk-00000003Cwz-0lhF;
	Tue, 29 Dec 2026 00:35:40 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLBf-00000003Cth-0v7b
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 00:35:37 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id F322BC12D6B;
	Tue, 29 Dec 2026 00:35:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 92F6D608A6;
	Tue, 29 Dec 2026 00:35:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 997C61155006C;
	Tue, 29 Dec 2026 01:35:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504532; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=q8D8x+vLnE4LNQcltb/6YuOOGVxnFmnN6rx6URPbS2o=;
	b=yVHlRWM/Re5gKvvlqAgV3yJ76c3FIoAQvqdvZ1BVPe33k8Sx7ThzEuXn0lS2YgVIp1U9rz
	0FEN1SbJkSKzMRq5GJMVYof0Ls9c+/JYFAkHeY3haejIvS+TR79rSjTQUtrSFqmWc+STvy
	gCUwtt97wq0wxQfdl/n9gfWcoxfg30pJZXFa7jagABY8CoDUceQJdFW06fKsZg92BgrYVt
	wIe4/NSJBNOpTouciMtptjRwiAQJp97p2sGnyYtPNoXu3rOLi/WPesrtWFMre2ykh1uWAY
	1VHb63Nwcx9HaJW6DVEUCo4eNPCxyryMgJzBSfm1pEF9f/nzPK6Xkd38FVobYA==
Date: Tue, 29 Dec 2026 01:35:30 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Valentin Caron <valentin.caron@foss.st.com>,
	Linus Walleij <linusw@kernel.org>,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	linux-rtc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rtc: stm32: fix clock leak on pinctrl probe failure
Message-ID: <179850444200.2685085.10957802154515433117.b4-ty@b4>
References: <20260918095853.1348694-1-congnt264@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260918095853.1348694-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_163535_437710_7517CF66 
X-CRM114-Status: UNSURE (   9.20  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Sep 2026 16:58:53 +0700, Cong Nguyen wrote:
> A failing devm_pinctrl_register_and_init() or pinctrl_enable() in
> stm32_rtc_probe() returns directly instead of going through err:,
> leaking rtc_ck/pclk -- and since -EPROBE_DEFER is routine here, each
> deferred retry leaks another.
> 
> Route both through err:, and move the pinctrl setup earlier (right
> after stm32_rtc_init(), before the RTC device/IRQ are registered) so
> disabling the clocks there doesn't race a still-live IRQ.
> 
> [...]

Applied, thanks!

[1/1] rtc: stm32: fix clock leak on pinctrl probe failure
      https://git.kernel.org/abelloni/c/8f8b7027110d

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

