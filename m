Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C874D606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 14:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zdBcgtqg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltxGTByp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u5qk7G6gupFSmk2rKgUhRKFx1Rd0Iohlf3xtEcUe+4s=; b=zdBcgtqgHqsoo3
	EN3vO7VkYRoiAocotvZkltwfcbDxZGAWJTkXIfOAfTcRgCEoRR/gGBMNVRqR3S1YyIPRNkrHHMuOh
	dC/3mxJllIctrWJ/hKn+1JuPUUB3dG0HRpbjXG+xbJQOGxkB5J8K7yPjtdbUalwguUPu5JwlzN8U3
	DSl8oHVgTJaOltplaZPSO0I6NlDbttcJPu8SNZmeuvgQQRACztmGo8NkKV0XJEy59FoqeMCuU3NFq
	kHdyjjVc7S9OQArqWCv8b05v45T5iKizVbI8GWXxw3y2pQ457KpAKI4ZJvcWzikk4YlBdjh0ixhjC
	Asry8xmdCRMLXgQBMlsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckEq-0000000549B-0gK1;
	Sun, 13 Dec 2026 14:07:44 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckEn-0000000548Q-048m
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 14:07:43 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1052911a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 06:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170860; x=1797775660; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5qk7G6gupFSmk2rKgUhRKFx1Rd0Iohlf3xtEcUe+4s=;
        b=ltxGTByplfqQl0r46+KNOtw/Z6ZiT2L06xjWDGc8SL06e+W+6jYmB+ONJk5ThM/Zlb
         HXDerfqboQNHoSsO1If6PheSCqIDH36WwpeUB/SAX9skYlBBAfX9LzdCc5XaE9PNkwBv
         Db3yIPeQ2WdeiLtcJ2qV5beuPnlAHpwB2lLXJPywxSQFhmYvOiYjEMVmFJxB8/3/8Zov
         QY58TVk0ictHEZ2WTDAVKV2nanb1rMBa/WItiN7/582+Y78oOt1+Wc36MmB2rvvIv8T9
         6Y/0s14fOadUBadBp7XRKz6bfMgkGQgyOKqvk9KKAw3fkx60z5nsJm1WUARHnGYusqHr
         J6kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170860; x=1797775660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u5qk7G6gupFSmk2rKgUhRKFx1Rd0Iohlf3xtEcUe+4s=;
        b=hOdIEkLCrD8EUYq4Ao4iIUIm8W0R7z7SMd4PBDOmJsi5cAeUE8yc14zfz2wDtragtT
         pg7I1LO9y2vi6M+lJsAY56PjsawVaLeuoUJc87g4mWw5zs1JLQ8MvZXzRa2A01uHMkjG
         67RfXUhD4i/f67TawLK7XfoPn5UM7rc8oxeC+ktBxQJNemRz/cdKXnsPIk7aeHPvybRk
         D5wzNfO4TqR1/SBi3AOLRurgZkt4RW1LkC19gI2iUXMZC+UWSmv7rLNU9u2efI9pHxEZ
         kxd1m1Cq2aFjNbowd7rEQmaOY5xxsxUib337mSetjtGXnexgnODYzDjvQiNQDzGOnOfu
         goTw==
X-Forwarded-Encrypted: i=1; AL+hErF4GqUchD9MeJ47kIWgZPpy2XoM55o1OYTPEmYS6TpoZnUFrHOH7qlBxHErDqyAhW7rGCPeyCtDv4gXt/BgaafR@lists.infradead.org
X-Gm-Message-State: AB4q+uF13jx981DWlU+mb/QBN0w/XboGzhEQHAJGZrI97lKppJSKj5TF
	G8XeD3r4yNBx+tsfZHtMnYPPB7X1dywThoa5zj9x20pylmJV1iuAAp/+
X-Gm-Gg: AZFdTZfiZMUoFJVReEvxUTum1CTrgwkE8AEZQpmQz3eCbUwRIAPI7lGJyp58UXLoIw1
	ZiGGwVg3VN6zua5p4SOMdAu76R83piZ0Uds8X6VIfleSaKGdHh1tx72O4v5lXYcbEzDNK6WlwWk
	N0GFPQH7crdHwI01+EwpbNWG2duEugnkfXg0TPiya4ERMG4p1zeHgSKXXPkn0yFSLx/CZUztqZ/
	cUw18kUGuFgbNqHTgukVOHmUuG3hXhrA7xfy+aeQY6dxd/lS3IpVVK11ekt4rBqYXmxOThxfmT/
	TRAwZ2wilJ62EHP/vKWWmksoZPUQmZBDsOFvuV6tTg9/VlJDEdUDLBGEd66zTqDLCIWiz29CTl9
	+yXSTAxsSJlqnQphOqvFwl0zBdlMHE00qdv2g2CgYZC7lhyiqfnGrc8qnTnrv1VGIJA2xRyn8v2
	zn8mtBeMp7o+6V91fP2MHY5O8MDnhxNTxTcRWy4y3B3MyXLVp563vUX5xd7OyBaUZ/WAKoyoMlw
	bJFLKsVJTSdUv/xkPSNhEFEiLFmeY3PUfXlm6WQd/f+SY1SweK6cYIe4D9HA3H8e9ZroUCQwmsb
	TiYEYmkVgjbwHmzlnDxaX43nmsQDVvbqWTIbB0yr/ddTh4zg10GK4f8+K404XYMPP5qiH20f625
	+OQ==
X-Received: by 2002:a17:90b:4d01:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b8e0647c76mr2960541a91.22.1797170860144;
        Sun, 13 Dec 2026 06:07:40 -0800 (PST)
Received: from 192.168.0.11 ([2001:e68:5474:eac4:d039:4f6f:f988:cf5a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm11120100a91.13.2026.12.13.06.07.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 06:07:38 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-input@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>
Subject: Re: [PATCH 1/2] Input: mtk-pmic-keys - fix MT6358 long-press reset bits
Date: Sun, 13 Dec 2026 22:06:51 +0800
Message-ID: <20261213140651.20702-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126000706.15649-2-iasnezhkov@gmail.com>
References: <20261126000706.15649-2-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_060741_058789_DEED5DE8 
X-CRM114-Status: UNSURE (   6.08  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ilia,

Compile-tested and verified on real MT6768 + MT6358 hardware (Xiaomi Redmi
Note 9 / merlin) running mainline Linux with mediatek,long-press-mode = <1>
and power-off-time-sec = <0>: holding Power reliably triggers a hardware
reset across cold reboots.

Tested-by: Dracen W <dracen1111@gmail.com>

