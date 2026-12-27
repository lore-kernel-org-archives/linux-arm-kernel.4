Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB768606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 11:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JolnScDh;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=XkwxmmLX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nah3Y9Aiz8sDFFQUu8padO2LyVuvKe54e1mDlCKRa+k=; b=JolnScDh/ZOwHY
	BqXaL7S3RpCYvxoL0YSlVsBt+XsXIRsDT9g5WepOzyUgvc8lFJJqa3fNhZk+9b/VTxqoM09twXJSG
	eCiT5FBXFgExJUEoR/BNxC/Gm4qxPlFODb1kCk/YQX94GlZeRgOSpQjZZJsKgm8V2ZQ+hWptpSrTY
	zS8lpa/3Fo+oYuBVIqgeIHTM32iQ+2C+Aavs6oAUTHrqSJD/Jnqu6SnBoo1Zc7zTF12Q+EhwKFehl
	WBrXiRrCTQD8EIVxmj2HjY1KjeEuuqZYFg+OVTICAi0YWRQZ5nMoJJKW2388YEYWgSkU/WCOk2ArN
	17HdiG+YVPxTNyEaDdIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhmbV-00000000cyy-0ggS;
	Sun, 27 Dec 2026 11:39:57 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhmbR-00000000cyM-1MiE
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 11:39:56 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 725bfc72b;
	Sun, 27 Dec 2026 19:39:47 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: jbrunet@baylibre.com
Cc: mani@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] clk: bm1880: Release clocks before unmapping their registers
Date: Sun, 27 Dec 2026 19:39:46 +0800
Message-ID: <20261227113946.1498313-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179637262495.3916230.8575397708031870219.b4-review@b4>
References: <20261130-7242f82796-u06-0@mail.sdu.edu.cn> <179637262495.3916230.8575397708031870219.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2b74cb64603a1kunm59b995e3285f5d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDH04eVkpPGkMZGUNNTUgdTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=XkwxmmLXj7JDxz+gAzQUJJeKOakA/VhqCsl8aIpMpzNYW5zE0krednhv002PadG3WwOTk0nzXvapzDvIqF9Rmu6X1S1L4WwJZoe/4unErucLveQOb6KopywcjHd/3zE+DQI8z8KhQ8BzDlp45KtcZoipwjLNWCw4fyccsIvilE4=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=nah3Y9Aiz8sDFFQUu8padO2LyVuvKe54e1mDlCKRa+k=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_033954_246944_4D95AEB9 
X-CRM114-Status: UNSURE (   9.60  )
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jerome,

On Fri, Dec 04, 2026 at 09:23:44AM +0100, Jerome Brunet wrote:
> >  struct bm1880_clock_data {
> > +	struct device *dev;
>
> It is not necessary to store that, just make it an argument to you register functions
...
> > -	struct clk_init_data init;
> > +	const struct clk_init_data *init;
>
> If the problem fixed is re-registration, please follow the discussion here and adjust
> https://lore.kernel.org/linux-clk/20261124231751.83938-1-joshuacov@gmail.com/
...
> ... passing the whole data was not really needed then

Following up with v2: I have passed struct device *dev directly to the
registration helpers, kept the base pointer argument on the per-clock
helpers, and dropped the driver-local clk_init_data workaround since
static clk_hw re-registration will be handled in the clk core per the
thread you linked.

Best regards,
Guangshuo

