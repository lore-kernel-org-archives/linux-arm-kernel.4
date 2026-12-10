Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33920606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0LGYs9nt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IcoWgBp2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=728F3dDRsOSBcz71qckof950KE/LuBn3QlWYlfcWw3I=; b=0LGYs9ntFAS1yW
	1zhvv2kmFFUyfPDNwRwrbjG0oCiNWjZShPyof+M3W6/ZmI4EfsIz2WI6uVt2Yek2xOPe4YbuI+hWY
	YI6//kYGSgBxUbO+TF6gBLiGYsnh10yFOGViNUNxfptM2keFfpBc4qqPJBc7JHgFw8JIjiqqEfE2L
	MXKG/NOcCigFUJktl/i1ORPwxbvuSUhG26eBuKPsP9lxJruLOFpP8N/KMQeJ+G1NnAKAV78Ymhglo
	ZUv/3ZMYWLMvyplHyC9uhzm3u3cIBdFMBmi1uhVwSaB4u5bsLJuxnurbZJKDmFgjhdkEbZgbkaBpR
	5bnpYPC+3JNBbxv12+nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdRT-0000000F3aH-412p;
	Thu, 10 Dec 2026 12:40:11 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdRS-0000000F3Yz-0plh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:40:11 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-8643c9b8a28so277179a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:40:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796906408; cv=none;
        d=google.com; s=arc-20260327;
        b=epsXXUVgJgXD32+hdSTLqKEqr+RTsE4xPCRpj4cbj8omi84AM+zt44rbkdm13nIB9H
         3q/MSzfQSAv2q/q33mOTa2u8tmqzsaNXzov9uploJzu++cRalULfSP/MXDHqpdxO5mdf
         RbPjNW4lu05CJCf2iUw0Gr1w9muRKZZVlSbJioUdwhXAc2RAgmU1OZmIPaO9doPD+32T
         fXSolBIHRPlZccjKHuas0hIWijRxQBmb1O/VFbkK6Ci29umvdDcfjmijuqFZwEcIUzGU
         AS+znPCuCpCbnuKq+DBiFv4UKMwgcgrL0VGqSfXLXF2YD5bsXAmLA/ulDzwhicJlXF6l
         PDjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=728F3dDRsOSBcz71qckof950KE/LuBn3QlWYlfcWw3I=;
        fh=0vaAkcYy1mJX2VlITcwR0DJ4Jj5e95kalIh6UJgdsy0=;
        b=jNZaoAdyIB6nX32e/DzZMcUTW0wQfzmdOxYkVWmO9G/cGEO8UxjHFXH32uriN9CIgx
         k7VkccHYuHr8Kz0zrO9vx+v3qrHOBiFAmPybfABdF8gi1JqLnnInysE0fm2nOrBSI2sn
         2KOCbS2uZNv6HxzRctaMK3d42O2q7EmigCoAti4MYIbdJz7asN1hmF3OyGtrEPvZbk+f
         GCxIaLtJ01gHvrPqZs/VO03ASiuYy2/zW+dny4/7IMU2VNAW/1la/UY8tYxDt7P53tN9
         RoCYhRaWrqoH6ndTC5AhzW52lJAfE5hl94dl/UJo+YsenkKhTBNhyMEme58zh/RUP/hl
         60Zw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906408; x=1797511208; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=728F3dDRsOSBcz71qckof950KE/LuBn3QlWYlfcWw3I=;
        b=IcoWgBp2MnQFP8lfRC9ueWnu8ArhjvIkrj8WCrstthDkDMoxGPJVBXP3ZuNCkIwPXt
         8ZwlGdk01kvpr+QFDwVRNk76Hz0j+yaTh3URc2WlfNNP+xWwXAICiyvmmBqsTceA2lOL
         WUrCUBdboqbZR8w43aKnFz2x2o8JCLCSXZQ1m4MYeQ0kt1ED4gBIBLF3B4I5rWpjqgVF
         9aq29d0u6ooVkNpyWFcz4oI42FJ102W+j5/EAh0eMmESWfltBY9srhuHyztU+gFSGJeX
         TkTpKeQqrE8cGlx8RjTYsx3GiF8OCRMCuD80cKr3sL7QZTGn931pIvMYDnjHBNyAU9u4
         2rng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906408; x=1797511208;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=728F3dDRsOSBcz71qckof950KE/LuBn3QlWYlfcWw3I=;
        b=FSMNdHVH+KUlEJqgHDtDNTrWgRNsF83WnqeyNpoCeXnsFipt0g9z+ktoS+l4T0NVJ1
         QEVsgRve9ruw4Eee8QIKNQktuGwb100UMB3aVVSgAA8dkUjKvJY7mHjSgauzaUvq55R1
         kXe9KP4BUTyM5echT+UimeAJR99azkCv2Fgrts+y/5//kzmHb0Kt3h6k4cJuC4TK5WLW
         x2x5/6dI+VRgkrp/RxUYjnjcsuLi1ju367OXde7JRNi2RA4fBPNRAboQtH1Laj9RbPRi
         fGfAe9oJ0LHyhpayWVN7qL4wnInEPAx/1T9YC81cDgz/RTsn2R06DTvNmyYXBTQYMU+B
         +kkw==
X-Forwarded-Encrypted: i=1; AL+hErGcH2fxsvnY5p4Hc0/xB96zy6OVls3biKSLjkLEIdB81XaNm7QNrss9tR42lsNgw0YtjxeFLtETwFgFdX4Q/Xnj@lists.infradead.org
X-Gm-Message-State: APuU4Z9wbnfRoPT1rm2ubTfHs76j2ViduslZApxBOjZyFIwYZE+J62j+
	JAeZHfgN4u1XmnCB4sqFIdjPwwc+SYLstiwUy/zf7rgeAiooEnHxS2BSK/SXkB/ARkIWGvdNFGG
	cdXonAm0tFmryeN8kn9N1ahLFhRB6eAg=
X-Gm-Gg: AZFdTZcEd6+0ZX8Vr4ZWjrU+Tv0NlHeLKQd+CjNDFiCBRfOmxg0oO5p7GtoGUOzoItM
	NSqH9uhAh7EIpDLsvky1ITtqlvtJDr3A7+t53S+iWh5XTqK64jBPPNJU7AmKZrZT6DkVUsgUJBw
	zbIO3jCoicYUybY6XP/7gVK59xRMcooQljDw1nmQQ/k/uxcjZY/QzS+6rj8nsb/tnBzwbYNdAMu
	asymhZMaGBpDWrgP9iLIAbUNmXYS+x2wYPcy0dM6wNlULChC0TsM7u2mVUebu3kcOLfQdHGE8z0
	1IB0wZMeK5X3T0TeelyCp0iVpx1/In+j3sGgmJWzTZijJ3obXrBKvUUi/8QwSouSOwF8+oM12wT
	yA9MMI/KVLkzw3g4pjGoJBR0t+FtkOjp5sPmhfWSuOYvWLWaxgnNTDOcqF2kzzJeVoeLFhOgLCM
	lmT7CXfwzvtwi1qH+j6bxmdcXeApCOoUF7r0XYHqJx2zhczDEh1YJqU94kk1g++yTwannaUDW5L
	oLiv6eR9fAVs2Qu59emYFovDN2AjpN/gsvXTiCSm0tPhlH/HW14dGZ8wWXTKebMmkB+MsLVjw==
X-Received: by 2002:a9d:77cc:0:b0:863:92f8:b6c6 with SMTP id
 46e09a7af769-8644450ad80mr4880891a34.3.1796906407892; Thu, 10 Dec 2026
 04:40:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210115726.68522-1-tomo@flapping.org>
In-Reply-To: <20261210115726.68522-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 13:39:53 +0100
X-Gm-Features: Aa3M54rxBiM6EfkaxuqdkfXcb_EeHjnvv_H4gMeXTXiCbsLn0ndR71E3VQ2oAs8
Message-ID: <CANiq72nTGVfcaHwb_tfQFD9BYC4GsZ8fzpaJKTo0G5eEdTpy7w@mail.gmail.com>
Subject: Re: [PATCH v1] rust: core_builtins: Implement __aeabi_uldivmod() for arm
To: FUJITA Tomonori <tomo@flapping.org>
Cc: ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	aliceryhl@google.com, ardb@kernel.org, arnd@arndb.de, 
	bjorn3_gh@protonmail.com, boqun@kernel.org, chrisi.schrefl@gmail.com, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	guptarud@gmail.com, linux-arm-kernel@lists.infradead.org, 
	linux@armlinux.org.uk, lossin@kernel.org, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_044010_239606_07BEF005 
X-CRM114-Status: UNSURE (   7.77  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org=
> wrote:
>
> +        let cstr =3D CString::try_from_fmt(fmt!("{}", u64::MAX))?;
> +        assert_eq!(cstr.to_str()?, "18446744073709551615");

For something like this that uses asm, I would prefer to have a more
extensive test suite at least covering once each possible path within
the implementation. Could we add it?

Agreed with Gary on using the naked function support.

Thanks Tomo for working on this, appreciated!

Cheers,
Miguel

