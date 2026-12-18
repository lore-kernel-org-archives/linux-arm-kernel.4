Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24CC606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LYaNvBvx;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=q1b1i+0+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CIT5X7WDzMpirF2S8/v6wPj3YimQZaW/doAvml+UEIs=; b=LYaNvBvxtcCU24
	ppF4SJ5XabgjNh773FBZZ9QQAlGs/3uS/YolcQHs8gSmHqjpNIzGSz15Thda0aGNDqN56cI0yt2bu
	DKeessyFns4YCCFv6EhQJteuojF5qIV7LsnMPHrL0nJwi9Ds6rpMJD8ZRzeqocrC8uusoslLJ3Pzh
	DbUrjrvwxv4DbxPM33+Ap9lnFNB+D0LjFaIR/wl1Dqmru7unLxE7z4ZXZe/7Vi4fG1m0/H1IieRRU
	Ef9LOoce/O25vSXriTbry0A/21c3HpVvAEJXLj+zezpquL3Khkv9ZEPm1rNHSKYJGOi3abFjMhzup
	WQa2nKaMnTEsIrFrk0TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeT8j-00000001ZD0-2mJG;
	Fri, 18 Dec 2026 08:16:33 +0000
Received: from mail-10629.protonmail.ch ([79.135.106.29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeT8g-00000001ZAw-3auz;
	Fri, 18 Dec 2026 08:16:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797581785; x=1797840985;
	bh=CIT5X7WDzMpirF2S8/v6wPj3YimQZaW/doAvml+UEIs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=q1b1i+0+YETCUI0s6//ISqFzr6xM6BHAOAWI9BLJ0zxrZp76p4VSqoCln6Qj5IYZF
	 BUxnKyZfyj/Nkzp3Wgb9kxSnYuaHVs0+l7P9xxhEjsjgrAIWFdf5DJ5Fl2ar+MuEd+
	 KXEI5EPyOx2ZhEmAlKufQ2kw4srXEyAE57jR3KXqdAnjDvQFbG3YEx803+zdzLK+fq
	 O7xe7DwLsMLl7MzSsv80/beAHScGGiAfNaeuVIVbwsbVGWi2VkIWlUSviwkeXU8go4
	 PXX4FV7vPOv0HtveIYbk9eXjQ88nkswTXuT62ckZd3lVcBdoaJTCPA330oe+TPm88T
	 /LvDpKpamUc0g==
Date: Fri, 18 Dec 2026 08:16:20 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 4/6] dt-bindings: timer: mediatek,timer: add MT6835 system timer
Message-ID: <vNMgVEjul-TfwTF10u-DEtLvhl7k6QNnTjsJHRzPx7Z9T-VVvnqrjOEuOTaQ2_E19KZ5gRkxLpw2Li692anB84oTlEeofEiUfENa8lRPOnM=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-4-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-4-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 364b43a68e64f4042a402d62f14973b46ee88f91
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_001631_070060_A9F42B61 
X-CRM114-Status: UNSURE (   5.26  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>=20
> The MediaTek MT6835 system timer (SYST) is compatible with
> mediatek,mt6765-timer.
>=20
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman

