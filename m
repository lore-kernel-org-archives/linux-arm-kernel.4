Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26171606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GiPG3TOY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzUoCARq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=; b=GiPG3TOYv+C7kAZa4fkoqBIFIS
	TdRlIqPYDQHaq9kizASLNFeuzSii5/Xko81XvwHLBHTF3kmkW7ueD3e75gqH+HwJS9Wv56aFTuaun
	82a53S/6QHnfJaA0YlH1FLpr8aajB57z1v4ZzZa0qUBPzwNsMVxpy6Drwy6McGd0xZsywFKAojCMn
	JADmc982A20vAh6A2kht5nsrRarVUhurzj2/HlCSNTreca4YGu5V/7EdH+N6Bftmee7FQRIrB/MED
	Mwu5S/cOxwAOI0vJd9LETWkLX+WXr8B6+4D5jo4r20InD3sd417QlF6WpdDIHVSW1EdXLhosARyY1
	MI/TkF7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlM0-0000000Bl0g-1PUR;
	Wed, 02 Dec 2026 14:30:40 +0000
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlLx-0000000Bkzv-12sY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:30:38 +0000
Received: by mail-yw1-x1129.google.com with SMTP id 00721157ae682-8b32daac9d7so75032757b3.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 06:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796221835; cv=none;
        d=google.com; s=arc-20260327;
        b=ksuUkTT+1R3hj9szZkVsPr59tMcko7e6Gf02jFpyuOf7+VuDh6Jcuhy1Ak+MSQ+heU
         MHLXFYQB63d37wy+h5IRUq6XuxZY7KvGK9rgQ0hA6RHFdERUrhxMO4suelPRw6GhS0SB
         3s6MMdiKdVLXep0PhQhX832gAysmWyGfkDkuLXJSHBlH7VyvqLQZabsOYIEMtEOi9XBp
         5WNvghOOgmt95Q75k6uJLzSzCW79WC8/mGaZWIASY40vZH9hh75Mr7hBhZxhFYryKXyG
         hSFymZBfgZKQX/f8wYIIZVgf1oQzCPmrwcyAkvImotEG2B2n47qO1U0S5XWMOqic9no4
         Liyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        fh=qFl4pEINiUFx/rD3OKWo0ZsCaXz7DALa+P6FMNCO3ho=;
        b=Or3P4q+eVFdLBPaa1lCpvE0kgRLcgaCZ6h0vxiGOwfmzvg5848wmrCdi0svOa9JZZq
         nbfYwpMxEO0P2rQFT8tkmuMo4811DY6zw01jtOe13pl/4RGPcTysohvIwlwcK79jfKFD
         nNVeOAvE1z0WqU2vdd1uSnBnFh9lKwLAExNP96JJjGxd/fSB8eD/r7seeBbmw8ci5EzD
         YA/XdrIMF5re3/Tze61k2aTfgcNiCb1NRJSCJri9oi77hbBr9hAXb9epRh6prPZqeOOD
         A+NymjlvshNLC14+K696EUqv4o6iMQ11wUWoZZlnMr7yD3g/yng8dC4slp/OrLfAP7w6
         RIXw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221835; x=1796826635; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=OzUoCARqEAvF3liz/LS5QKEisrqvowpKP432rsjTUvJaByOmq1KpFgagJVzImm4eYi
         103/SyeT+vQoheT+Im5BEcWdcFq5H+lJBBg683GsBV62341QoqPBPlj5jKLwJB+mdoNx
         fWa4ukP52InV2a3IwZkggJJLrRryyQZvApE3ryRjeCTf88kjEcIx6MUHxM+J+iC0FCjU
         L+MpcrmdoT2/JvCZpfQ8xy43gsduvdSylcVE9D/yA5KnPrJsUQQ1U7aiPW952rQFuTNe
         9wUgv+x8qa/9OWhqSdQsF6QKyLujQTFWxSmOBsmEA5tvUr7rGh/p+xSZoYabk5tKNoXV
         1wqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221835; x=1796826635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=unF6c75r8mATwSqBXzeZs9IDc5d3+BAkUkTR+TlGZ/j0Gt5Ov1zhyKrHQH2JMtTRRU
         EQceri3kb6KtmMaWGxQPSfJDGLa9s4atccILEJD0W97oGvbRGEs3s8x86H3kp4h6B1XG
         8p+hEogiSHqv9QF5+eY7IBEP2vcQmfbdCDuniO8gRfNIsI6oEOZX3Jvu1Gq7COFKSh+E
         gdSN174Qf5KD8I9mOv5vJHrnEVY84jlnag8CaBev9danpqLIGP8o1WCCtfontc8KdQd9
         lpJEiGsNv4QsQc/6Q2u35HFpN7aKgx01EfQzZUe4bx7a8/3iTD7oRthoMiqUihO5bR1N
         qbIQ==
X-Forwarded-Encrypted: i=1; AL+hErHR4YM273c/B6bVkxGzvupxPn0es8gyPFQQdyCOXXgG7+hNzKUyq78y/MFNqH6iwzxhhhyUY8dp4ExLLHovTMLz@lists.infradead.org
X-Gm-Message-State: APuU4Z9fcZwRkakYJVqggo8vC2OiwYRIFlYwMXDaJ8aDICVWij7rTzwt
	xba13XJ7XDPJqRCJFaab+CpZGVNmB3SHkcHpVzsvhdKEee4v7sx20OhloaZ+7cQz94ecOwmzGdM
	QZWVVTJaMYwSzVe0aAxb9WIde64iwhKc=
X-Gm-Gg: AZFdTZdSX24u+itLcbm/V4wQtRZd3kCROSVKBkdwhOe2Qip/z73hFZ47ejh5fi7tByK
	MZ3+Tkuuos/IVGnnVJ1NpkNG9DzMGFde1gvigC1MyYUdhiLGP+7gMd5VbnpFx3mwukyI8SPSy+4
	GsS9G4gt/7NKE+fE5Cvd7Me1ZRx0FhOlqjESE0YMET2oUGpwW2azNMs6dIQX05L1Zfr2IzrVw6X
	vouFXva3cZo7JYEw3ZScFnZtFMM0Kns6/0XaLMrH9keuIwKlQFcsX5PlxpETHghMZGXGVoNoWJd
	dS6PG6rzoTqx55nrkqua2jkgT0IKclpCNXSdl9fjaYnBhOcCEXsWZZlu3rOvF7l1S36cYh7Q1bJ
	1Ot4zv7XAva71DmJ8e/1joXyEHK0XRb8ngowfYJg=
X-Received: by 2002:a05:690c:f16:b0:8b0:a01e:2ce2 with SMTP id
 00721157ae682-8b518ec3105mr168389917b3.15.1796221835276; Wed, 02 Dec 2026
 06:30:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net> <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Wed, 2 Dec 2026 23:30:23 +0900
X-Gm-Features: Aa3M54q4BeEZvjWvSPE9yEbjNHP0kNFQ_mcRgxaAYV9r1pD-6MABm-BzD4Iqhc0
Message-ID: <CAKbEznuB_nMQPvFM3surM8+0gaJGYypW6BNrmfqWc--piG9Kug@mail.gmail.com>
Subject: Re: [PATCH v4 08/14] accel/thames: Add IOCTLs for job creation and submission
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_063037_347000_E0D70729 
X-CRM114-Status: GOOD (  14.24  )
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
Cc: Nishanth Menon <nm@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, linux-doc@vger.kernel.org, Kees Cook <kees@kernel.org>, Bjorn Andersson <andersson@kernel.org>, linux-remoteproc@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, Andrei Aldea <a-aldea@ti.com>, David Airlie <airlied@gmail.com>, Sumit Semwal <sumit.semwal@linaro.org>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, linaro-mm-sig@lists.linaro.org, Chirag Shilwant <c-shilwant@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Jani Nikula <jani.nikula@linux.intel.com>, Shuah Khan <skhan@linuxfoundation.org>, Robert Nelson <robertcnelson@gmail.com>, Randolph Sapp <rs@ti.com>, Philipp Stanner <phasta@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, Tero Kristo <kristo@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "Andrew F. Davis" <afd@ti.com>, Thomas Zimmermann <tzimmermann@suse.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tomeu,

On Sun, Nov 29, 2026 at 8:37=E2=80=AFPM Tomeu Vizoso <tomeu@tomeuvizoso.net=
> wrote:

> +/**
> + * struct drm_thames_job_submit - Arguments passed to DRM_IOCTL_THAMES_J=
OB_SUBMIT
> + *
> + * A submission is an ordered array of Jobs, so a sequence of Dispatches=
 is
> + * one call.  The Jobs a client submits run in the order it submits them=
,
> + * across calls, and a Job submitted again while an earlier submission o=
f
> + * it is in flight runs after that one.  Jobs of different clients have =
no
> + * order between them.

IIUC, as all jobs of a client run in submission order, even across
calls, its independent jobs can't run concurrently on the two C7x cores
of the J722S: each one still waits for the job submitted before it. Is
this intended?

I sent a patch for rocket that runs such jobs in parallel. It takes the
dependencies from the BOs each job reads and writes, and runs the
independent branches of models such as inception on different cores:

    https://lore.kernel.org/dri-devel/20261202100555.3122236-1-gye976@gmail=
.com/

If it isn't intended, how about giving each job a list of syncs to wait
on (like panthor's queue submit), and ordering the jobs by those
dependencies instead of by submission order?

--=20
Thanks,
Gyeyoung

