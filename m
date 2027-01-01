Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E05606A685
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 15:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vJ/kaVpR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1H9hhR+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nnX/ZGed1JS4Rq6yb+f81RrZ26ZkkFvZbj+g5wxHCEE=; b=vJ/kaVpRIDJX5X
	lMu8tie5N3+rOYg89plM73LSbsR5xtrTsty1FplpVxVn2zTxf2Dj2HJgUIKp/YYU+g9PDoBJn9xME
	61CKHdA/BQsR4+2MoAdBN/ivW5DjBPsg9zEhJ/0elPjpI2rRMqzvJ39dgelcgz64GBGPT2JHm624t
	A+8Iqf0t4Kx39KKVj1JPJqFcNdYOym7Liy6cQM/nJchzJqCXQHEYD0Bhlzbl3Q+K/QK4QtMAtE15T
	ykMM5g33BsNI8jX8+/E/K0EtKlS6gA3DpMJ/lyP/p2q8nY+Qw7NjgfCBsNCHPQPsnDWtvTIPHZPNc
	kt2xWJe4IpR+6j2hhlCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWu-00000001bgw-1FFK;
	Fri, 01 Jan 2027 15:26:56 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWs-00000001bf9-0XSz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 15:26:55 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38af265f23cso19588301eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 07:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817213; x=1799422013; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nnX/ZGed1JS4Rq6yb+f81RrZ26ZkkFvZbj+g5wxHCEE=;
        b=U1H9hhR+tC2tfZva7d1WnC8YHON296k9RmA6qZk1ugKgtnF9lzMSU7JvN4bWenTihJ
         dpV+Xp2PsgjPO0V5oMNMlZ6/3elBvbrha7R2MavH6LZ84TV93Uc0S5ajZf1oPr44EPfz
         O2+JH0XK/dxVhR2yUYiByn/1nz5VOCFOpIRanORGWZv3zsmGNiLOpovltkviDdvKmZHv
         4oOEYRGfAzmNYM71PM4Hk4JKy/r979Zmq442IrB2Vfnu/J1s6fsT9lsxxcXr8sTp1lGi
         vgDNzVfr/UDfeZj58o1SNsT2VBeZr3o+v3Qzgv409TDv/MXUGJOhQ12GNQngBzJ1tHi2
         qIaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817213; x=1799422013;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nnX/ZGed1JS4Rq6yb+f81RrZ26ZkkFvZbj+g5wxHCEE=;
        b=oYzbgOWYS7VxUOAg8ajZ400KMcYe/YtLIHqZI6M5K4JeND8rfczvku9Gj02zElwE3k
         m5FNmBnvMQ/4AGXf8lTQWrMZb2zFDC+DfrE4njDIbT3v7iDXGBafJwCoV3/xdkzW5HEU
         uwI6dAJ86sncg5aF6Zyau+s9vLXTrAILb+HXoyvVYvZnUKRYOlVzcN4sV5BpYhQbyAli
         g/wcQKUTpe0xoFu1O3bbBraF+xmxiYSrrZ+alY7gBUy1PRS9LYv1h18W88eVfgwUHgAS
         IqDERvVBZbkIzxh5zWAR948RlNTo8QvQjeUzMIoLAaBGufJPC6Qkpj1RQehVpY67hxYj
         WIwQ==
X-Forwarded-Encrypted: i=1; AL+hErFGqBOD9CL+5M4MPbaHFt6KuX8fCPKRU3Wje2sLhx4AzEZC5/ZvEDsazbyx0V8cxFK8hJSHLt5EUjT9QST6w1md@lists.infradead.org
X-Gm-Message-State: AB4q+uFl8sLi5QNlombCAvv9VZE/5I9i3X4hU14lc5Wirv2Pivwl4iZx
	S2VSrDivU5dK0FBqtQan2CeXUJv2xpbg3YuswAfyCGRwxWWTCdSns/5T
X-Gm-Gg: AZFdTZcMZb18bmRMygyZaWK8X9hTRyz1nRhCzyhIlC9iAb8pgYhahM+J+jPg3vFba1T
	6olVbp20YeY7tCecZSkhNoZvjQX2vr3ghEi2SeLelJxnfB8OO5WHneTFdJazAn/4q6tD2GCm/jg
	ZiFbVGqUDNYHgiL2ZwPsFAKuXuUv+gXN0CUJPIQhEv0blrKha0+Cxs/6I4ICLgUmFOz88VzDk/q
	ogAVlaue2+JXuBx8ItVMjGLpgSLd2lwN2Oqk7jR4maq25QvFcSUBNgEE1qxoo0ZiTzWIgLF1+/1
	poKoEqi4jUs82Mk2re7HgFM5WCx6nbNgwVoVgS1qvez5mJk4sft2R5ez0xe1Gq7bV6X2eCRoIhq
	+phf40g2RqHfpf/Q2Q6zciM7i7bItAMS3Z11J8QHDtfG25mqq6tSyQnP9Bi2H02dL2ThfcwAEG6
	JPN1KusMNPrK9yhokdiGD8Mf8HN4vHAJBcjSvxrTFTfWdCPdbQdemO2RwPKX1TZB9DYRWA2PSVv
	UiRPldtVu/1Q8n9BvBZOHDPhsw+FPRh5xo/3DITa0CDKglvhLxtnX2pCYb7ec94mbN/sGqHgb13
	hke2mF8k4H4KW2TkhvAF9gV0EKOqac/Dw7ouq95LUBJWmioEJhISy0L9yYl4gVe3H//GutXbVf+
	vX0DH9W+IFH0SPXt9WKXjkpes0pFX3/8HYHcxCg==
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id 5a478bee46e88-38d19f9e351mr36787760eec.23.1798817213322;
        Fri, 01 Jan 2027 07:26:53 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm100863253eec.1.2027.01.01.07.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:26:52 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Igor Paunovic <royalnet026@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Tear the device down after the devres of the last core
Date: Fri,  1 Jan 2027 20:56:45 +0530
Message-ID: <20270101152618.a614ac682bdf78c4@lapis-mainline>
In-Reply-To: <20261231140309.521956-1-sidong.yang@furiosa.ai>
References: <20261230104711.12a127184be9-utsavbalar1231@gmail.com> <20261231140309.521956-1-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_072654_170406_BFCE60C8 
X-CRM114-Status: GOOD (  13.76  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sidong,

Thanks for looking.

On Thu, Dec 31, 2026 at 11:03:09PM +0900, Sidong Yang wrote:
> On top of it, this function has to take
> rocket_cores_lock as well. rocket_probe() already holds that lock, so
> devm_add_action_or_reset() would then deadlock if it fails and calls the
> action directly.

Right. v2 has no devres action. Each core's devres go into a group that
rocket_probe() releases on error and rocket_remove() releases, both
under the lock, so nothing takes it a second time. The lock follows
Arun's and is now patch 1, because Sashiko also found that two cores
unbinding at once can tear the device down twice.

> My "Count a core only after it is initialized" [2] conflicts here too.

With v2 that is one hunk in the error path of rocket_probe(): your lines
stay, plus the devres_release_group() call before the num_cores check. I
will rebase if yours goes in first.

Thanks,
Utsav

