Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB27606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 20:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mssMAEum;
	dkim=pass (2048-bit key, unprotected) header.d=postmarketos.org header.i=@postmarketos.org header.a=rsa-sha256 header.s=key1 header.b=P3Ao12PQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:In-Reply-To:References:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=swqkilnPBv8LTaixY1a5xNnbkKL2bST10HmVS6vAoF0=; b=mssMAEum8hMnGuI2UW1rDZfo5F
	yYMTm68O3FWb1T6Pu5vdmLzDLtX4E6XgMOwVymMZMUTSkajpl5B+UrbeRDI00NCrDw0/6Qq2Qw3IY
	fzwwaFt2X1HY+Iy1H4OfRhtzhdnSrBpyKXpSrAhGlFbfWlk1G+uCGp8k9SP07Lkt4anzRQz0IkRP/
	3Az/ArUoM6vi8UNz5oaZBqrUSUI27PnhmmCfWNErK8yFJzFLZ7MuOsbU9ytTNprpc6RA07DUgkCUY
	2EQMNQd/5ff3MQlmxTCBTE927m2kDlSX3hrIcxpONwuP5WkLuy7bPK67fHZekc5mVkzJmRUNTywKv
	0kvopPZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPVh-00000001ByE-1dxr;
	Sat, 28 Nov 2026 20:59:05 +0000
Received: from out-1.mta0.migadu.com ([2001:41d0:1004:224b::1] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPVe-00000001Bxm-07Mt
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 20:59:03 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=swqkilnPBv8LTaixY1a5xNnbkKL2bST10HmVS6vAoF0=;
 c=simple/simple; d=postmarketos.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795899537; v=1; x=1796504337;
 b=P3Ao12PQz57RYVd1/cr5bgQSVKj7tTu2Kjzkykfx61x1gauWe49FBUhsslQj9ObjEgVyoqAR
 /YyscpaG1du4GqYnXQ4A3mLH4vXf4GEYzrIaBMZwPo6FtgfdtGkNUhqF/AXW/S7di0lQsjx8a7l
 nzLtNOeJmA7FrInkqQqURIDfBOSEE5wV4f4ykw3/YlsMchux1NTcuJmlE0UYu9REBEmSEtTekMg
 cE/QT/eX9lWtKAY6YKD4yeH9WlvEAlXjo1pQfGLeKGb5IzxPsT1S2impQulNqUnOiDo9VrxjjC4
 PUMad6IouHaYTqvMDa0fVgEwTdsbYK6sOs0u9JpbzoB5Q==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id db0d9ad53f6f7032;
	Sat, 28 Nov 2026 20:58:56 +0000
X-Mizu-Trace-ID: db0d9ad53f6f7032
X-Migadu-Flow: FLOW_OUT
Date: Sat, 28 Nov 2026 20:58:09 +0000
From: Ferass El Hafidi <funderscore@postmarketos.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Hans de Goede <hansg@kernel.org>, David Heidelberg <david@ixit.cz>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Val Packett <val@packett.cool>, Hendrik Noack <hendrik-noack@gmx.de>, Ferass El Hafidi <funderscore@postmarketos.org>, Sasha Finkelstein <fnkl.kernel@gmail.com>, Jeff LaBundy <jeff@labundy.com>, linux-input@vger.kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] Input: wacom_w9000 - rely on touchscreen_parse_properties() for resolution
User-Agent: meli/0.8.13
References: <20261103044708.2461481-1-dmitry.torokhov@gmail.com> <20261103044708.2461481-3-dmitry.torokhov@gmail.com>
In-Reply-To: <20261103044708.2461481-3-dmitry.torokhov@gmail.com>
Message-ID: <tp8cy3.3dx4chclbanza@postmarketos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset=utf-8; format=flowed
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_125902_671612_1526D31A 
X-CRM114-Status: UNSURE (   5.18  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 03 Nov 2026 04:47, Dmitry Torokhov <dmitry.torokhov@gmail.com> wrote:
>The input core's touchscreen_parse_properties() helper now parses the
>touchscreen-x-mm and touchscreen-y-mm properties and calculates axis
>resolution in units per millimeter automatically, including handling
>axis swapping.
>
>Rely on touchscreen_parse_properties() to configure axis resolutions and
>remove the manual property parsing and resolution assignment block in
>wacom_w9000_probe(), along with the now-unused local variable.
>
>Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
>---
> drivers/input/touchscreen/wacom_w9000.c | 10 ----------
> 1 file changed, 10 deletions(-)
>

Acked-by: Ferass El Hafidi <funderscore@postmarketos.org>

Best regards,
Ferass

