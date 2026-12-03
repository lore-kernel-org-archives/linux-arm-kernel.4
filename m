Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFCD606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rMaRgNG0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGxJ81hb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=; b=rMaRgNG0IvuNmr
	5SL34Na0qvxCO1jJJsi+axWODX09tcwwLTZ+z0tBDlq0rW1zbAMXwpFsM6BtpT8D1TDlgKu2jLrvf
	eziFEpMCZ3Q6s67GxTgE9fzGiU3unpL4gHy2VlwWpK02j49FtnsWj3ONcay2wXj/gWadWzZ5lihpD
	15FLmda3nMiFjE+X6EGMsc+X5OZmwEzThlKxCho9EM7CYxGZHKNhsxFjEqRUvsxvE2LDHcmW4CMV5
	IU+s/bUTDVfXO4XBSwrez30aQ3Odef7p0KMb4jAOsMxZk5f8dP7TasguqhcFaGh5v0Ay0LQnceOeD
	VHtN6mokd9HvbvzccoFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ87j-0000000Ezug-2pek;
	Thu, 03 Dec 2026 14:49:27 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ87g-0000000Ezsq-0x2U
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:49:25 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso628435f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 06:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309362; x=1796914162; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=;
        b=qGxJ81hbUVxlFAZ+t2Ge5k5azsSvBxOZ9DwndYiK4asceqvmVt9IblJKCobacx7i4O
         Il6rXrC5p30CuXUrUEcBIeCxwUb+REPz/Tov1S7+1ql3gdHQXtOUV3l/ubV3mnrBtzeJ
         7YDEExfzzw7l99kA4HXyS5Vk/sGxpsYy1/ZvrOM0VTAFgFUkKhz131JahvNc4IlHkKcX
         n7etqcqeNTIQchF4rwuDTjTKPEdYl52rqruFYAZi1HF3gfwGENTvjL5LOLBaqY0z7114
         VE1gjqSzsoL0DFw8gw9vQvucrAg4c1Vo0wY9WMbhSbemguf0GyLOPnBfOszmX4HuJcZK
         lpLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309362; x=1796914162;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=;
        b=MK368dE4uNSCgpwn6oJkkFAOSJWHzYelAUfhc11fj3y/4zjoDm1FbKjkOAMhfwTTni
         301WRMygeV7GsSnH1r5rpj2RO1KjguBxEm0ILNNa7QgBD8Bpm+WmC/ukWNQyfXPBIdiu
         TqC+lA3o26boeN7mLwJ5/osfnYVnJStJUgBZgUjn0lIRbADgJ4vdvvpd2d9wHtXqYW8P
         r0r9fK1tzaEIMGfBqcTXpmwpBDVccivEdENrv8ISUq5k+sRkCJIQsDT+e0oH/FVca4LA
         wKdAlEtGbKnPx4aczr1Z5OP9lU994TNorw3mX+Hz2PscSKcmLuKxlwX51yZIzZs17Efh
         jbWw==
X-Forwarded-Encrypted: i=1; AL+hErGUel3YS7FWSO1inPs5PrLTaPzGXHTMhRz4k3UzEKnrnai150Dm814CO3f9utBkCLM17BqJPlndsXlXM0o3lI8Q@lists.infradead.org
X-Gm-Message-State: APuU4Z/TxSQC17jWSPdtjGv9CzBIjFMyb3a43xyNVknb6uai5e0U0U54
	n9WXrLqRL7BgfU/yNbPPD3ed2TOxwZKUxJkYFDVY4iLlYi7UJ/T0eU0=
X-Gm-Gg: AZFdTZfVG8mprscehIJax68KT1cMaEtuYEO4RVsL4EoZRni46u3LGaO0wEH1D47cmmw
	VB1QSDp+1e66NJ0L3WIzr12UHqfmYGpsTHY9XSSklYxk00JNXx998Q8l7+j1xxEW47gPP0c9sqv
	+EnxPsFV7c3vhZZq+ogbtT/G4kaPMAqBHASZtkPCC06VmdTDH11TbZ73aoj6VebDdahPyi+G6XZ
	9aTA7q5tBK6+moCAB6O+cP+yjDxUs4BLWBoKIDv5xdlVMe4/f2BygsKFeaeq8+2gew1IkFSVbxW
	3QIfX5UlZHY5pZvAHxMyNQF18cinPiUu9BV7adrOLyypgntqqN1I1rBtaYcz163GBXFNlD186ev
	Dy+yTLy3iYI/8foYduE11mcXclsnMS4EIOI9knvTKtKevu/RSGUk2vxr4SNdpVI0IMx0l3Lo+pz
	hQxerc+tglodNgIS4nynnNwAOoG2VH4WKm02qFadSXs+1aHLTZ3EpXJJ3dyJkzaPfzs+7p6o8c0
	2NIoA1mh/bkPGVvgeZ4RTm3UGavz7FcK/pgCzuZtnjgCs6Zp2vgPy1BEuVWJ4ZCryQ4hgsrRs6J
	nJUArFa1tW+7SEIJ60dPdl04s14ih0f6925EkNFRzHlrTBkv5E71bRWD8dPotscj5BTJsNUz6Py
	aBNU5Mnt3A6GxpQLEQqIaVWHkkw==
X-Received: by 2002:a05:6000:25ca:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4abb831077amr86250543f8f.53.1796309362291;
        Thu, 03 Dec 2026 06:49:22 -0800 (PST)
Received: from gm-5411.seco.it ([94.32.53.128])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm71927084f8f.19.2026.12.03.06.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:49:21 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: u.kleine-koenig@baylibre.com
Cc: Laurent.pinchart@ideasonboard.com,
	airlied@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	heiko@sntech.de,
	jernej.skrabec@gmail.com,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	lumag@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	robh@kernel.org,
	simona@ffwll.ch,
	tzimmermann@suse.de
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Thu,  3 Dec 2026 15:49:09 +0100
Message-Id: <20261203144909.22899-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <axEqRBm9EJc4PtVe@monoceros>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com> <20261203013324.30650-3-gianfranco.mariotti94@gmail.com> <axEqRBm9EJc4PtVe@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_064924_785332_A9420FB4 
X-CRM114-Status: GOOD (  11.02  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Uwe,

On Thu, Dec 03, 2026 at 09:39:42AM +0100, Uwe Kleine-König wrote:
> On Thu, Dec 03, 2026 at 02:33:24AM +0100, Gianfranco Mariotti wrote:
> > +#include <linux/i2c.h>
> > [...]
> > +#include <linux/mod_devicetable.h>
>
> <linux/i2c.h> already provides i2c_device_id and of_device_id and does
> that more effectively than <linux/mod_devicetable.h> which ships all
> *_device_id structs and thus introduces a bunch of unneeded build
> dependencies.
>
> Please drop the latter, also because I work on removing that header.

Thanks for pointing this out, I will drop <linux/mod_devicetable.h> in
v2.

Best regards,
Gianfranco

