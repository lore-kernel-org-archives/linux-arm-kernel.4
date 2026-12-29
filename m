Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25944606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4tY8a+sW;
	dkim=pass (2048-bit key) header.d=gaarai-com.20260707.gappssmtp.com header.i=@gaarai-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pX7WIrfk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=; b=4tY8a+sWf4qM8a
	myyxEQuPboeo3fJ97nLJ9NFonaub5hLXy30bzUJ6PMBdHjpMS0UhWiLAYyIP8UIJajsbh3p+cDglU
	AhZbFQ26hi7UJd6kh6db6XcRZRI3fux6lu2ft6pqizYDt8+At/CXKinB+kL43v2kLqsuF47m/kCV+
	DJki7XDTD1wlgRCaZM3jzsuRmtYopQhGvZbPb5qP182ewufIKG6YSzdrh4ijHN25ZvLvjv+zq/PQW
	8f2EhZ/8fOkpWnClcrr+p/Lxkd1RKTwM7icmKFuWGgoxNe1ab5KIKFZGUl5Z5KvNsBOihIyCQm8ZS
	gwj3baqJL8nG4Afl24lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia9w-00000004GtQ-06Cc;
	Tue, 29 Dec 2026 16:34:48 +0000
Received: from mail-qk1-x735.google.com ([2607:f8b0:4864:20::735])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia9p-00000004Gqc-46aG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 16:34:43 +0000
Received: by mail-qk1-x735.google.com with SMTP id af79cd13be357-953020da262so952380685a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 08:34:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798562080; cv=none;
        d=google.com; s=arc-20260327;
        b=T5v1lDFYy1N+oU29q4H4yZSNV8o58zrLHa6hJvYrXIMdC4XlMzTLkNDNy/ZpTGTIzL
         BtdpIhZy284FywnHo7NA69NEQ66zxG6/10c1YESPDmuuWcf9D1vpNpvDDSkywcCn6LWE
         G2JKpk9KZj1OxCCEBeg4zScg0rHn/TOkumuB/porQifQjh26DgzMOXXzkC2tH8NRMqeJ
         gnFvp//frNmHfC2mT6ew0aKR2YbRKe5Fy0xbQ2oPNfAecCFjXwRR+848wHQgIOWTAIAk
         k/ZlJbjL4geP5OMhk5rpwVyi3HN7tu1Szewp2kFfqcv3do6EaCSD+sKsudwTnwROm/Uv
         a8VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
        fh=egsqwe3+vyfb1s9GrAhuYe66fraGXASr8vN2iTIkVGA=;
        b=EXoP9A5tQnIaYjsmYQKfG3QbyEhyhyHmBsO2tiY3V1HOtqieBlxYgczrJOYpYlddEh
         eC0pQ17cQWJV/vGaGAnhz6sIh4EQWmfEbxjE9xZJuAMBGIvFcWABYV/UYv1Ous6f/08E
         2gm0lrTXTLzY3rE87oM0cELDNCv0dETn9n5ByAuLQQ/K4KFCj4f2bzvBraFullvwmoKb
         eO85JEo59PGIV7KQZBCQBbNEkM3s797ontnzC7o2882znDimfI1bzPVaQ8a+LZDFvL09
         2ktZtKQO3hkUPzxR0Nt0yZqTTZzCHfGIf4lsuC5TIz41T8NyUAVQCXP+tvLSsm3/d2kW
         ekpA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gaarai-com.20260707.gappssmtp.com; s=20260707; t=1798562080; x=1799166880; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
        b=pX7WIrfkzZ3MqzZdFN8aUpCAaI3cctDzyIZI66p3KKY4pv0evJrrxAj2uY1Am93p/C
         L6l5/Lms5DauZhExinhDMfPVmEqaINohndUg3+18Uaa7ZoTsaD/YHtCswwTIxvoKeUC6
         BA6he0f8yk9Hz+1teLOD1JqT3Wer/i1JNrqVklVpe0+AP50Zdx1D1WuKcqHg9c/sWPq8
         oGRWEt63kJ8aBYLqqLQn6m557rabbNdoMyt9GiTvGrIU0aRxecas+LqPSmSEJrKgVzlb
         9eZAGEEMFHQQdYgNQRzY7kRGyiK9v2czkmTAWKVjhhsQhR4T2irnCxUyFTcNoIZ+84u6
         VIGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562080; x=1799166880;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
        b=P1XRWQxFoIyFgHAdrOmXfWtby96O6DFDgAkdnJgaCQVc1UhjygFAQdT/Rya8Iiejlk
         D2/M4HSpDnQ3OC4m8McWtQ6BRXL5/24M/DbxuDqHYERgaabfGEoObojzrvzGA3FwYOiQ
         Pd9OhFV6y62Hrqemeei7V3xG3uHv4Prb0Sp4SFbt4I/1wh7NieaXBx0xrBlGZEcXxsu+
         ucFoXvHaTctZK0f9c/o1Qwx5N9EQGIVbYn/9TOJ8nnbEXxJHWn+t9JxFxBjAoHUlVXd0
         F8H0/iwGbVAbyIvhrso/0oN8UT4195KWZLHDzrW7dCSs9SPEh72Rn8uEIBqS8C7np4D6
         fjjg==
X-Forwarded-Encrypted: i=1; AL+hErFQFwC0YNwwTLdQ8T3mVvJMopTBFqLVW/tSaBUx3noWljzgkAvLZ1H/O0SGkkyev63G/KzEeMEMBM92lJJrId7k@lists.infradead.org
X-Gm-Message-State: AB4q+uHSaSl2r1FCZ59uB3DozuenL/DgJ8LY/wahHV5ZIJTdtfdxLYbJ
	NWxgCl6EtPYcP04bnTdqpSzStBBcSCcGRFdL04i1FeusvBNqHcq03USUFYPe1OKFROZAMD+GqoV
	Hn+eJd8w3IkqnvW7/hhP/ONmGIa9qZeydIdo6I75S
X-Gm-Gg: AZFdTZc7NklgLLsXuVJ/Gj3EyIeWnxAI2Rl3lFfeEXi5W+G0Kuy+SHdB/QfyYE4WnBu
	Zlxb5Ycrsa7qLFfAjir42sCAR5hsONVbTuCn7Q1PPc4AeKUNKi52+Qzd7NHPBpW1xAn39XKxCAc
	EardIEdvcggWZ8iVg32oBbadO0wspuxnPvj+Aonn3wd3XujDSENyHMueTHprOMs+XyfNthJ5hb6
	miTIZE0ZRZRaCmjRpntoxc0RZYS4UuAeBedBKGljcaEzleuzt1GMKY4bnz/ChuVhZB7ShYzxM+F
	vG1rz/B7zG2g90Vh9qrkYe6EZtztJgDAj0X0Zo6MxcqfMxqlD6zqoaIJrMznGLy2NJVPNDokqwi
	kyiBCvyqU6VUjli+agiD9rrzXrbswZNlu+b0DhkmeF4WbSQU4gMjK5dz+UtFqgXoOdhYnd1fGif
	wEjCuLb5900yAuBNgz
X-Received: by 2002:a05:620a:4409:b0:949:70ec:7e98 with SMTP id
 af79cd13be357-9562ad92145mr4149950985a.40.1798562080518; Tue, 29 Dec 2026
 08:34:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
 <20261226-r36max-st7703-v1-1-cf923fe4b369@gaarai.com> <179846220666.103090.17846600133109144060.b4-reply@b4>
In-Reply-To: <179846220666.103090.17846600133109144060.b4-reply@b4>
From: Chris Jean <gaarai@gaarai.com>
Date: Tue, 29 Dec 2026 10:34:29 -0600
X-Gm-Features: Aa3M54q_XD-8LagyzlVVSebD7voANP2RbTLzttNM-awNrUNgd1P0C_U9MN482s0
Message-ID: <CALNFm-ACK3HwygiO4Q_9nFTZ9tFQbWUUo8ydYdwNDX-MLVuF7A@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Aislpc
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
	Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_083442_125067_41D45190 
X-CRM114-Status: UNSURE (   8.30  )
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 6:50=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
> This does not belong to commit msg, but changelog.

Thanks, will move it below the --- line in v2.

Chris

