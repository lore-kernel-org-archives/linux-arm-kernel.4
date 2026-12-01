Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F95606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GkEGPR5T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dplH9xRE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=; b=GkEGPR5T9BHlKk
	f3dh94/4wWCxUQdAiHbTW5/O59srxqqIn9zV1Jv4N02NSnO+5DaipyOuZ+WsDVnCwxP3vTITcVZXM
	QX2gWMVKX9H2Q5K6CEEQdi7cyDWUEDY4pAjSSRcjfiuPGvi1x/uULgynXZWaCDTSZgN7XyiMfZ/j9
	IJHMFBxwpjpcsMbzn8LuSj7Otc8noO9Q/i2gXGCZVK9daD7hWHqptEhQGFurPCEmpwChgdXCfk+Ft
	fExyp2q9vRNRNe9V8/MLIPyfbQwc7NJpsUG7HHLdk6ccMC3lRx0Run2Wv+6dP8QH+l+F/goktbyBB
	zKPGhmnjwA3Vsqykmw7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRo3-00000008xJO-0drt;
	Tue, 01 Dec 2026 17:38:19 +0000
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRo0-00000008xI8-1wMX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 17:38:17 +0000
Received: by mail-lf1-x12e.google.com with SMTP id 2adb3069b0e04-5be4716d76fso1245164e87.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 09:38:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146694; cv=none;
        d=google.com; s=arc-20260327;
        b=VsLX0ZPFyXdbBmqvfEU/YwGjeN4TOrzDBsP77JCqa4dt1PSHhWmE5KbcTPlk80H5cH
         UfxGGsQhVue0lYpEGEC0nt2WYAQSv3MC6+lTirlol7LzPpe3vD3L4XY7kP0wn5XfiMUm
         ic2ndVNAmVUu1+GkjDw9aVSfimU7DEAYCPqLZGrJJRX1pccyKWKLYRRx6K1bvQILGM2J
         esRPuAjZxROE2xKYy5J/taXfFq6V1POydsJQlbLvg9nOpYoXNMa4GOf8gGiOo+6k7CcC
         Fk2AqgvkoIK85qs/Tcbi30H99cmRQn6Lh4PleRm+QsHpHnv4EYUHPYi6zh6vCpZkhoCA
         Ns5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        fh=DzNN94QQ5yYWw6SoDom+FpuRlipMBDdmCTALn86Fcas=;
        b=ZHS5klW3gcNLRY6a3xJKqAQZK7dJoq3C1h5RAxlUqn2eXueWZ5CV4sHThwRd8elBsk
         5hKTuUlwP96/jPq+38qtMU8cznjYuzBnas24Zq6IG6yeLaBTPXeHday2AguR9SDkiM1R
         TANZaoFCZ6pjtr3tRGSp4zwFsc1bb0GEEyTR8APL+vhNGdpgUkPxyeqPuI3X4StgOd8a
         UsYQHdX+yLQDkXQ2u4EXKDx+hLunds8H5YrZQj+f9ulj9fYqLiVfY45Swjn4RuykHfvN
         JepmCiReoa6jBYl7AYSALqUItNz0J79DPHiFTF+LtBlsntoHcGxgLwyfuXIRceLZCfvR
         aJdg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796146694; x=1796751494; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        b=dplH9xREqYSBtFL7m2WRKfg9mkmQ030OtZVk1RH6HZ9hm70GueKalZ44M1Ys1ffcpU
         l5hYPn5dIIsGhnXOshqB9zvLVz5yQN3t2ukWaD6d0XegEFPsr0PMLPmfHJvSbZvqxqP9
         eXeM2lyFWICegycHp6kZrIPg4Sfb/Kjaha8d6J05JSM5viZmwAqi0w8ZwHrWJ15kNQo0
         6kMaWXD2Fmk8gPxQ+p5PQ3BKkmAv89aCqC63rw9AZWiBr4MGoVFUVN+WuhyfNTptOGRZ
         C7gIiOEa5hbJZLawN7z83F/HOxmsvF8EaYn6UkHqCuNOj6va2OR/BFyJmWsrjt59n29j
         O5Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146694; x=1796751494;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        b=FiZPoSU117CS/qCpuJsrW+fonDFjVVBVq7UYARz0OaU3MxmTV2QY8TMyFn+QUajtiW
         6JnaI1LeRs4iST6X5Dh2D4NgF5vP14OkFlGpIts6LrAuYfpelpQ2MeN6dRDncHJccC6Y
         4VlLTgQ47KEALTXh55XJInNhdK0tphGLzn4IUjY24AAxXE0gwPZcPXyDN25ouujr9qnB
         v/wQH7qirJ+bleLiQiDjuaf5ghVRZnDRyDJMtgaCOcNQQDywJXUZsvb5zdcy/jANidYs
         TCLr5F0MPPhSPHs0D7heyoooSZoesBa6a0df8N1KexwQoGwNKMjTQVhZ3zZgmhsvcCoM
         KAIw==
X-Forwarded-Encrypted: i=1; AL+hErEYBDYpDbJoMW7DFKgJSE7eNigTyY0kI6EIkXzEqtndsb4d14bfP4n6nOxQHsXcgYvkijxnj3x83LTORVvIdjHz@lists.infradead.org
X-Gm-Message-State: APuU4Z8DtvkYcU+IQP+AkmGsQXLsY227nb91BnSEIV4WesDEKTeDBLQi
	nhs5pQky3IVa4Y1nlL7wl/PRWakcwuvSs+OsspspWgCAHKyo2X++J2BX16cF0NM3tZtcA79jSeb
	pKpwOWwYHP9Jc8BvE+VACn3FleeWBL0mULcEaqQZLfw==
X-Gm-Gg: AZFdTZc/GYIS9JhHHyEAKNkPd1255+CqXhEwlSBLsQ1Oc7qc7zOMQUWOzExmsR0K+J2
	4l4Cba2I52168lj/Rv0hJxhXVmDPlkue5Z0LZt4W3HsswYFKs7/0U70oeaK4H75XDBEqvqZKZEm
	8FmGiux+c+MAkIXwDD16VCR36/fM/xsXE4L/p4qjs7D1vyaK/GDfZpvmrS+IU222cpz5LpmhrCG
	POxzOxYLWXNZHWaE0b3qajjZWnEacna03Wte+u//1GSrWODJ2U3EHBmTU93IunOK/Ju/tnCZnTP
	slYPI7hhV0S86e45C8Znr7xtd1ObbB0BVbzmGucW4IGoLwmyQBLQM+14GiI3N5hGBcSzL+NlQk3
	x0OH4uF1Si7POCb3CMtHw1OH25H5NIoFDbtzlIP8Qv3YKnQcti/zNhh+vwqPWyAJ1q3IWQPQ=
X-Received: by 2002:a05:6512:23a4:b0:5bf:df58:d669 with SMTP id
 2adb3069b0e04-5c1bc69bf2cmr14058384e87.1.1796146693640; Tue, 01 Dec 2026
 09:38:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com> <KlrStotqSi2pajqlEaiobw@gmail.com>
In-Reply-To: <KlrStotqSi2pajqlEaiobw@gmail.com>
From: Arun Iyengar <aiyengar1990@gmail.com>
Date: Tue, 1 Dec 2026 09:38:02 -0800
X-Gm-Features: Aa3M54pRVZQFRxV8viczTa1KUlxHPFtyMAcfBlbD7pP4OysX3h42MBZ9E4giaZc
Message-ID: <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
Subject: Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit
 reader setup
To: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>, Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
	Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_093816_523488_52CC8B5E 
X-CRM114-Status: GOOD (  12.32  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jernej,

On Tue, Dec 1, 2026, Jernej =C5=A0krabec wrote:
> Which part of stop sending patch series you didn't understand?
>
> Nothing of this will land in v7.4.

I am looking through my e-mails (me, the actual person, not any LLM)
and I am not seeing any such message in my inbox. If I missed this or
I accidentally deleted this e-mail, my apologies - it was not
intentional.

If you would like this to be dropped, I can re-send later. There were
also a few other things I was working on vetting; if you'd prefer I
hold off on those too, no issues there.

Thank you,
Arun

