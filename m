Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48472606A692
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c88F3HcB;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bV+V6Goh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=; b=c88F3HcBZ2+3UtfMOGDIZHHkNp
	tXn9QkwuOyHJ3BdP1o1d+27woNi1gh1gkF3etwXAfJePrxIaIYHcqbbDHEe+Bz1hl8I2nI8htZMjW
	bapz9fSRijqzLLu+gyuBQP5o/w7SCSDer6+U/GtU/5ju4kbG/MSS+f97e1yKf5H4r1TGf3ouEqq1n
	t11pNI2fZRaL/Nz1FcOstW4aYDXxri1e3XdGVgG7N5y7Fobkzs+ipOR0CBzodM2VsLKgxDDRP/56j
	OrWOYsnpCvCOtVUE+6MucGH1pmngCmfrogWLZx6gUW+75pa6+5ayhOdnPp4+oDmqJAOB1z0I5jg0/
	ZeSviSDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKMo-00000000fsj-0o8O;
	Thu, 17 Dec 2026 22:54:30 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKMZ-00000000fnE-0F6Q
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:54:19 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso1832966a12.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548053; cv=none;
        d=google.com; s=arc-20260327;
        b=AjoFvy/QJVLjhYfmuyDzDq80HS5h6C/gS4QOxvFfiRaZbtCtynd2KS3uVEbET+7bGL
         dbTQZOd8TnzCh8eblt3ofoNztKkNhT1ThmMXyUpChGp9SF6nOJr23DDO6nLzXrxlLQHy
         YAAMe6DzPw02ItdO00KycPye+KcbhPvUE7ZUWtZ3AjZypFhEdb5mSAge2vrHKcmx0tJ/
         rtOBeHGrKVAJ4+vt4C3OYxiCtYUxrVhceoA5+iFssXRY4rOAOCK18Qax3H9321Xzr7nH
         IRYlzqxn/Wds9kO/pzBlqKcR8q5coM6hPERCTyqkU+FCk3YryMGN03odJ4uihjyfgVhN
         Rx9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        fh=hXroo2uK7KDHOuEOgihhRTHHmLVu6DQgijWx/eSz3nM=;
        b=RL7rRjXB0HVYcO7d2R96v/l33DrvuCYG1Lo7qdt0KLR6yrhZap5tcb4F6wq/g3JwkP
         n751My+MR1zgFPMkfK3D9tx8Gkn9mtzU2ofzi/BgtYTIxtUYfqTtUasuIVGlGP+gTVg1
         Np9r4EG/CpWszgwNY5UW3RAVsuxgCJbG/drJd0m9WW1M2Dw+DogHaPz4CUnuAy/HTkpR
         WZXTTCSFyiAwSXzrNS7gmeGNlJZEFsnwqsQn4y/IMOuMKelXqqE2zBi6iuuroStqzeYB
         CnXircBp0qBybI8gvYU4LbJpK6pfB8JjNDiAA4bXF90i4ZB70tUWK6zy9dZEp6eP+VNa
         bOnw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548053; x=1798152853; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=bV+V6Goh8ScCqar/9PvGFd0l0EQI0S9mGhwcc0ftGjxRWqfYSSEwEqkfTWvb0AT1fs
         TLfBBK8c9o8vn4E54GxYiMqm57Bjfv5YBVq4hUXKQJOW1Qd4SmNBVYXrqz28ZkA36fOz
         xuiLqrjeMswFR993Zk35OiZf3v7s7EscuVRbA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548053; x=1798152853;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=PYGhUJybcCu8xfiImneoTOXg+z1F2EYfvhCuQiFQIQczrUwhn5R7pecYRlEKjBsVo+
         205g0oGUtiIcgT+IKxQrlhO6cEFzinBbERHhUFOboNI1/l8s55ezxw6jqiR/2KdVqvSp
         5DZ0apWotgdsJi2LyJCd9No5u9tYXv21DDwlHeFugxNGcqHCEfOS6GhEZY+JbL5xUkT6
         9dOz8GLqMbI1QYOPs50BepyGj5nVetXHa+7YLRJ9/FXN/Jafgbn3BAnmtOKN0GgUyKH5
         Gllo771mxc1IhiKycZCcSlofD3gbRYdXMMdZ7UY4SjnWy8Bqt5WwMXMo2VxegHhKLF5x
         sQ7Q==
X-Forwarded-Encrypted: i=1; AL+hErEg+WxN7l4iJGK2UqHUj7lwwgP8l052QOwADWlLAE8fK6h/sSVU+5GR3ykXDuGtdHM3JVnolvqbmx+g/8uENPHC@lists.infradead.org
X-Gm-Message-State: AB4q+uH5oBwWZaF9Kf9SJkmc1kAkm4pGQEH4+/k2TeVUpYTSCkSIdx5T
	9vHZ5cK5RTxOgsIpvqT1HTxcJ3yD8CzULdaujm97LXRRe+UemAeXCtnLfH3ChNDyytupLyOFY/7
	m0jTo1xP3wkqpXcalywCzdhfoJwFQEEt2g8Ks4KMI
X-Gm-Gg: AZFdTZc99JqqN4DqD41CJGN40knX0NClBdJekjryjTBGDXEkSNIRQrJIvwzBCY0CRy2
	8nJhAyAtpF0wdpQ9/ioKVOWCIm+OPqkF7N7uOZXmxXsYbtnKUgwE6YIhNGAsd2Dp9giIs7syFEr
	I/+0I48ySb6hrFYfUVywIzJNHwP+v3PpJ0Z/PfEEHNJIDBVAuB/Rserqy4+ygyN/xCkS1Wedzw9
	sSZzBDdk4vosJpeKM6CKCmt9cQvBw+dFPOMz9g9ufPuoEH02IxzcAdv8xwJx0JHi/WZkVWcs/tj
	7AbMWHvDHZm086hwSvv7D67qDGMMK8NQv8yUBfZFdrREBUeeToMcK3T7O8R0g0WTYQF3bUk+npb
	XfMJpbtzaLEcPfplZJzMC9lbHQMyRXPwprvy89MdTSqsJim/YaPeLLmV48zJgeKA3NE2lDb7eHh
	wbDo0seTmqu3riy9QMhw==
X-Received: by 2002:a05:6402:cd8d:20b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6cb35389f83mr1511266a12.22.1797548053191; Thu, 17 Dec 2026
 14:54:13 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:54:12 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:21 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 14:54:11 -0800
X-Gm-Features: Aa3M54pJZCC0ag0hyH4iy9iVosEW507lPr8ue9MK0YEuFj0Kc-FnAlynzA6OmNU
Message-ID: <CAFLszThFiowUkcT+oxF_jjMVYcEhjBWqqea1YspBaGAQi42Pjw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/5] kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	David Sterba <dsterba@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	Nick Terrell <terrelln@fb.com>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_145415_115630_1DF7416A 
X-CRM114-Status: UNSURE (   9.86  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
>
> `FIT_COMPRESSION` and `FIT_DECOMPOSE_DTBS` can be passed on the `make`
> command line when building `image.fit` (see `cmd_fit` in
> `scripts/Makefile.lib`), but neither variable was documented in
> `Documentation/kbuild/kbuild.rst` or mentioned in
> `arch/arm64/Makefile`'s `make help` output.
>
> Document both variables before adding new FIT Kbuild variables.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst | 12 ++++++++++++
>  arch/arm64/Makefile             |  1 +
>  2 files changed, 13 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>

