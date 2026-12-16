Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74443606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3OOXok/w;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8CQz4oP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xtt1mBDamjWerXhGCSpNVM4/trMndRWIO4RqTphRM6k=; b=3OOXok/wCYoxkb
	T1Bk70ag4dNTzrkBH1W2Bz6Fu0Gs2lFIqA0WR00gNM1igGoCyzBLvOxEGS4MqEvB+c1htcGvhPtA6
	sSKiUY9iKO/avvUsuzlLzg/KD1W5rPGutN+V2WacJ7mFU14iQsRofAICQpBfjmN7Eys0ljHMeLqFg
	1pttwOUNHIW+YVQSaFumM3+WUBhFvD+Rxvt0PAvb6OqS5/g6ldCnFu0uQXfROLPnXpHJMBP6aF/w3
	lUN6+mJVbu7BbaK8y4QG21Qgq3MhvnuHWHzKkhlkMiFueer/VNqoZ31FIlA9O1OeLKnNOHqrQgvDs
	uTnLjXJnYKn4kMC1lHqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkPX-0000000Cx2d-0sC7;
	Wed, 16 Dec 2026 08:30:55 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkPV-0000000Cx2Q-0pZr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:30:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6057C61828
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:30:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A9AA1F01562
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409852;
	bh=xtt1mBDamjWerXhGCSpNVM4/trMndRWIO4RqTphRM6k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Z8CQz4oPdfsb5mYkF2hL6pea82TEY6KTDu+R9E+DPBDGj8aZ2skE7eL6jf18HNQut
	 7LLKisOdeJPWlx3qwUM4DyrlfcSDr1m7AO/4zEmYjuQ+W3MSyo3/QqwJPW8acMgVGM
	 QIHXNLkmKuXzlUmEUSgdGK6kRsp9wWzJcgkPuMtE6mIv1va5eC+tyxbwjquoptyiHb
	 v/yWG3SeHAniEUMUb0cfKF1C62F7XuTHDzGZai3Lk7VsKRBY6wHnonVhDCBmLozFeC
	 5yB5aWyEQbGCRKD9QHvfQUHBvxSO7qLeHaGpGKQXWxPmcmzYQ3HYJC5cObpaOM54sc
	 E345S6LRa4jdA==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b00573377eso13188491fa.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:30:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFJ8JX+FjLBDO4jZOQwweioHuF01eTPwpPZwaT9jWK99/J2RkJykt4QzQ1c8R8SflH6A8kH67WoqwMKSDiWXict@lists.infradead.org
X-Gm-Message-State: AB4q+uE82N+0H7URrd5xIYC9jU8qqjbUOLmcIWRKlJe+OFZ3nOlQ8yDc
	sXWvh6mc0saJhsxBokG951u99L91ghHLvvJK5727X0xRS2TXshS+r8xeBspNplNd2LgKNM0EBUp
	76MmS1MTv7qwT4D0Su7Ai2BQjPXRawH0=
X-Received: by 2002:a2e:a543:0:b0:3b0:cab:5379 with SMTP id
 38308e7fff4ca-3b9caaac428mr6047181fa.17.1797409850919; Wed, 16 Dec 2026
 00:30:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214021616.959177-1-wangxiaolei01@kaihong.com>
In-Reply-To: <20261214021616.959177-1-wangxiaolei01@kaihong.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:30:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLk-ywhXtOQ+zkjWQs-XRPOX48R47DtAUuWk86Psd23YwQ@mail.gmail.com>
X-Gm-Features: Aa3M54qOiUd_GXvBTHRMRyUKScRJdARONYAGLRdPw29YkKvi8eRR2blj2cXlXog
Message-ID: <CAD++jLk-ywhXtOQ+zkjWQs-XRPOX48R47DtAUuWk86Psd23YwQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] pinctrl: rp1: fix RT sleep and clean up map freeing
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: andrea.porta@suse.com, florian.fainelli@broadcom.com, 
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com, iivanov@suse.de, 
	phil@raspberrypi.com, linux-gpio@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 3:16=E2=80=AFAM Xiaolei Wang <wangxiaolei01@kaihong=
.com> wrote:

> This series contains two independent changes to the RP1 pinctrl driver:
> a fix for a real PREEMPT_RT bug, and a cleanup that removes duplicated
> code and a small leak.  They do not depend on each other.

The patches are nice so I just applied them.

Yours,
Linus Walleij

