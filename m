Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC826606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 10:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vTLqFScI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AL34tABb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=; b=vTLqFScI+YNSemzr6x16u2ujPg
	uPRfw9UFaeuq+aGu/z5T6l2SxPOVRThuz+XcHX5wOIa4kujulE/2UUElol0mGGFtX0Ikw7fesmJvn
	EhrUWLVLTgmqZFTh3u5VGnUvKuF+ygRJpctQChRo7DQ1FN6dne0QhgZWPNOCq1eDJ39XwJaz1Sphz
	5qtV6Nq0cWyPXfZ6e/BYk+MWbETxJmCS45VbNVLlaQklvhPO3ZG4J1AUg3jZxmJIK/bNDpfApliWV
	AA/kMuo1n7qaAtWfC0fLU2hN6+oHi55I/tOuv+q2fDNCApGBCwbtvCroD6cq0lceyQRUe8Qem2YBz
	pRTCMkSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbkQ-00000001naT-0Jlt;
	Sun, 29 Nov 2026 10:03:06 +0000
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbkN-00000001nZx-3hQK
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 10:03:05 +0000
Received: by mail-qk1-x731.google.com with SMTP id af79cd13be357-945e6d9ceeaso819492485a.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 02:03:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795946582; cv=none;
        d=google.com; s=arc-20260327;
        b=aWO82JnsKEcP+ejEKqmKZ6A5n7mSlJNX8MqCz279YWBdDHaKXi2GBgrBZWDokUxpFO
         yocum/nuGeEegkAQueElldH/wie2kKkEuh96GbAer5HKo6f8V6NCdAiaBX7fAyLs0K/F
         wIefb/cWeotjnztddpD0dDw2AGI4N+FA8FOURWTwWOFFa6HKvfnJb//FNnuqmbQ7F40B
         9He9P9Y/AvuRi3VOZk7ncr4LGvn7qJzRFHfN73pk0rv9p3THwqB55CJvns+4/EkKCfSF
         yKcxM6FCenrf5zgd7x932Jh9L01ZpgFPOXL1bZHEJcEwGl6XqpUvnZW4SfjXO21rwjj3
         Uyfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        fh=dvKPVlqx+lvVnN7MYKcd2TIRSPQ6xCDeDAzFTw5GJgo=;
        b=B6bzSRRv1N/bX0PiOJXChjcirzRmihw+/ulPEuf26/8fE1OekN2ASZwJFsfe3dZBdj
         HA1WXJ/tPQm8BXGTRdfXmhJIiWpK9c3yC9QPVqvnYMshhGZgoAqCKk2Gwm4cAme2Pcl9
         2dd/kxqJljOW3EJkpYmaW5KX/fGeBDlAKDzNLNh68xnbSnmnWD88QLRH8PdqxK5FUzOG
         YsyjrIjy/kdNnoWb6XVy0z8cb5I7xbn1497ZWxM5LXmBPONAUg3l85RHDlzlUKJA6a3r
         gIOEjJ+QCOo1t6eSaLNuu+43TUK9xVKDFKcsL9KqMSow7z6YoJU+SDotzgPfu6uL2vuh
         y08Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795946582; x=1796551382; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=AL34tABbWlqGgJEEY0AiHzfblDcaef1qdDMhkoAXzBuadlCJ7DTNNvE5RcxvSPEKpc
         SH9wxZMmfmlv7MPnM64W6cBFI2dfuE511LgmYNYcCImzoGfGm9tQVfdzszrBNEMY5gPm
         EtZr4ISseUrM39JCzZ2qH4StoipFN8rpsGym3OA/BKBjJTX9xn+mS6plbiTho4Bd//m1
         PdSzaaCMVfYi/T6WeeG5cimsEeg2KobGMNG3k26VEEdFh824w7wYD9QAvkLmgonQjz/E
         Trm3F7RYmapm1W5XEO60v70DkFj1+aSS9tcJR9kGlSQwxtioOYyP7ra5IGXKAEP94Xve
         3ctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946582; x=1796551382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=siyj72e9ljcjLW/3Y5M8oKL6BgqafReMD074B1XfaL4DdNjSsEv0GHUJiXehvVKOUE
         tSZxvmMBjZXruG7tUd9Lfi3cxtI3FPXxOLeuTBB7wy45VBDrL6RN6PuCpZcQ2v6J2Yp1
         ayXbAq8psKaChAWaJpc+Nx9ut+Q4Ga1AYicHa6bVDQhBTBroaiRxbUmefCvz+MI2/0u1
         0JXlQXuxipcOo14Xh7yfyRPJF7bGrYhpUEjSnrFsFlO6DQ4eaCADc1Y0Y2CnfElCRG62
         0+24y4gat05mH5b0m3s2YSPx8g2OqQGkuBb+GtdCoUEQLODONo4h5BOTv8+waU/cuww6
         szcw==
X-Forwarded-Encrypted: i=1; AL+hErHCaU8G+XAHjFh9qlI6Sk3onFqxJfdYF8fzaiuqXWD3QWHGuMO4oxP2n2j5Y1v0oIr5D1ADR0Z424Soh9Yk6+48@lists.infradead.org
X-Gm-Message-State: APuU4Z8BpCMLk8N3dURfzzmcNaxIy7EhNf5ReVt2d79rBNyIdHvzipvy
	/kFnTYRjIHBPmASO9UixfSYfrzKmj4zXPApemzBxNWBQIZFSFDr+0ljaTYUOUHWorDiNnI2Say/
	z+FaKcLr10IyB007bYYBSoRIcX+UH7C4y6eV2zn14OQ==
X-Gm-Gg: AZFdTZffwQ0B7k9h2uI8o23oRguyT4uXKLSV9XjoqnrC6EXp/o7tbiAvalD5MThg/l3
	RlE3CdE/srwzNnMITTnPoXlrGCmMk5twmgoG3HAkRJllz0P+ourFjsKLDLebqehl5Sm66SeD7PQ
	Y7YlDJqyTm4JQQbfAkmncjTjQ0vFln+FDWARAhaOxOacXVfhE9nAFkIzGwdsmZfbLtNDRdOWqGk
	uqv5wxXqc7cZ2QDqAth7KpX6k9WqELB+sNvgcJXmhcA60i58zRY07B3z+uO+jV+8C0IN/XfcVnt
	mO/8p6o2mQ3A3LhnSxTMTmpFrwk//eHX1xMZH4BrhAVQ/i8NlDo7bH8wy7JkvcQzQrKrXjpsJh5
	6VIQTnz5+Dbz3Q8PbNUxtf8DnrgwIBin/jj5YLQn0WGGZJxyKzPIBChUrsLe+SfvWzF5LK4zXk5
	lsvm87dBVHn/gyCQJksRfvnjdwDRoFBcfdlt5TENEX
X-Received: by 2002:a05:620a:8387:b0:947:8f04:1c1b with SMTP id
 af79cd13be357-949ba7e4216mr4863537485a.3.1795946582229; Sun, 29 Nov 2026
 02:03:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-7-3ab40aa17157@tomeuvizoso.net> <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
In-Reply-To: <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 11:02:51 +0100
X-Gm-Features: Aa3M54prkYx1d2s0G0ortxXu9zHoF1bc_-aVPDtAWe7JsSStISzOXNWU4ZYeCkk
Message-ID: <CAPsqS2TuMqariZXAHj8tCX7MYjcLEif7J0zQXVZLiYvK7uX3cQ@mail.gmail.com>
Subject: Re: [PATCH v3 07/16] accel/thames: Add IOCTLs for BO creation and mapping
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_020304_028983_78BA04F9 
X-CRM114-Status: GOOD (  18.52  )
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
Cc: Nishanth Menon <nm@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, linux-doc@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-remoteproc@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, Andrei Aldea <a-aldea@ti.com>, David Airlie <airlied@gmail.com>, Sumit Semwal <sumit.semwal@linaro.org>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Tomeu Vizoso <tomeu.vizoso@gmail.com>, Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, linaro-mm-sig@lists.linaro.org, Chirag Shilwant <c-shilwant@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Jani Nikula <jani.nikula@linux.intel.com>, Shuah Khan <skhan@linuxfoundation.org>, Robert Nelson <robertcnelson@gmail.com>, Randolph Sapp <rs@ti.com>, Mathieu Poirier <mathieu.poirier@linaro.org>, Tero Kristo <kristo@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "Andrew F. Davis" <afd@ti.com>, Thomas Zimmermann <tzimmermann@suse.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 26, 2026 at 11:07=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 10/23/26 08:39, Tomeu Vizoso wrote:
> > Creation returns a handle and maps nothing. The client maps a buffer
> > with DRM_IOCTL_THAMES_BO_BIND at a DSP address of its choice, as a
> > Vulkan driver would; the kernel enters the mapping in the page table
> > of every core, because we cannot know upfront which core will run a
> > given job.
> >
> > We use the SHMEM helpers for non-contiguous memory. Contiguous memory
> > comes from the driver's own allocator, which aligns a buffer of 2 MiB o=
r
> > more to 2 MiB so it can be mapped as blocks; only the GEM DMA object
> > and its mmap and vmap helpers are used for it.
>
> How exactly do you do that? IIRC the SHMEM helpers can only do 2MiB alloc=
ations on a best effort basis.

Only contiguous memory was aligned in v3, and that doesn't use the
SHMEM helpers. But I have remeasured the performance impact of
alignment and have decided that any gains are not worth it, so I
dropped the custom allocator and I'm using the GEM DMA helpers in the
soon to be posted v4.

> In other words you don't get a guarantee that this always works and when =
memory is fragmented the 4k fallback must work as well.

Yep, thanks, now that I have dropped the 2MiB alignment and am using
the helpers, we allocate contiguous memory if at all available and
error out if we run out of it.

Regards,

Tomeu

