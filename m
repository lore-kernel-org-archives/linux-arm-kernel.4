Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAD9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f2p+n3Fn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H82UP2+c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FIzO9jbF5KT1Rn5Ule7HnphE4GnVfcbkEbVF4/JoR0Y=; b=f2p+n3FnNxfkYn
	/45AuEe60qxKb8kutvBsKSeTveqW+0mYzMGt6Ih6VtbDl4N4ODp9xCxPk6Cu35aoTZ0cSgt2AXBYN
	0j8FRaIsuMOfsUqa2K6xaY2OFIK9gU2l7TcTkx0X4Ho7CaKD8FkqzWfA3ziHYXRVT+iMHpNAdV2gV
	8F7k04j4mk8XcBxC8uXoM1F1/Jp6Oqfj5a0HZ/v4LzZDv/e30g4l2SDexlbscA3lL+k8XEyIOL+pF
	vhR3ES7orx0YqZzqjFbH0bty75mYdUo7R9/5ER0CDXV5LkSWWahCVC3qvYjASB7J0nfDlf6Ot9Tdg
	O4iXkXICmS+zJqJ9T/lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeEG-0000000FFdq-3goh;
	Thu, 10 Dec 2026 13:30:36 +0000
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeEE-0000000FFdH-0pHs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:30:35 +0000
Received: by mail-lf1-x12a.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so222583e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:30:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796909432; cv=none;
        d=google.com; s=arc-20260327;
        b=cekOX4KUCN3zfKRKxhSGnGgukmYkGCQzMj6wD7nT2w5z7CwoNN2QxcFOiCCp3H2NpD
         uKC84TYTxLEYa+EDR+Pe5sKpEG4O305L3oXreLDLKfPC8TVSmyIwiUUpYqDnkdJrUA8z
         n4l65k+ncQ0Y1TxZ8yMFFCZIj7SJIGWcKQjpRHZyzhJE/lZqa3x2hJhsu0VZ3vwrA0YL
         IlWSXPQIvMrzR0sRjRGQZk5jK3mRplN021n/XgqNAGLVlVttlmsZikn0HvDTVwwuCY36
         1qcPwylLsiUD/0VGLigGHe0C7eT3RHrX0a8yT+0uMEfmepOgNNMzKgkHig9O0yE0Afl7
         rPGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FIzO9jbF5KT1Rn5Ule7HnphE4GnVfcbkEbVF4/JoR0Y=;
        fh=AG4SIzo35nC3n3aY8o8twF8wLpxsXneWHvYoBe+/CD8=;
        b=hg/wcERee6XqljYBtA4AZFL2mX5KcEXHTP361CtoRoMUSXAn0gI1d1Qh5nY8wiRxyE
         FhTR930IYxY1gAs65jZ2VG4k0fYoibQ5/+NghikJ+3ai0FDsT9KXNMwQvnzc/mCg1I3h
         4POIlkG4hg7JD8wO84VzlKg38cyX70V9548xin3pMwgDfyTqUX3xEZIk0yqybPelbA7t
         bA6vzkGXECuviBfUatji3yRO8R/YkkYOn4SwfgB+i7jKWN4MV9HDlVWZkJahU/2uuP/h
         hI1F7cz7CHdeSvTeJGohZ5+SePATvetBhlm2rbRzAxRixpSuV/N1e9dVq3eY4HqF0MG0
         4utQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909432; x=1797514232; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FIzO9jbF5KT1Rn5Ule7HnphE4GnVfcbkEbVF4/JoR0Y=;
        b=H82UP2+cNMoOf9TYSXup1DJMF79w1MJJs1CsSPT89xY3Wv4RE+zoW65keEkZg+rN3a
         X3gYkmWEhDlP7mDCIrlPjupEaiTtxSIjKOvN0eHLlvosdc0WFPXdJ019mTM/EKupLNJS
         8FGoGJil8l1HEtrZfzJkQBIfGrQ5U1V0ZFqrjAfzsM1bmM23FBwUiJLdwa1P1wvxmKhz
         o78qPb6ukEr063Iy0nbwY9zsVGDJ/cfCjDRqoYA07c+6jxkEXdZ0BdXxXpaOtNU8pOXQ
         ya9MM9+TomuoUSYVJRO0YLQc02rAEy2vKjPAgDt3guGZOZmHkOWR/ynCtEGlohPXTQfR
         eb5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909432; x=1797514232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FIzO9jbF5KT1Rn5Ule7HnphE4GnVfcbkEbVF4/JoR0Y=;
        b=TNMr3D8nst76lBZaeLuPos/ljCRkp/RjU8niM68jT3AOzabebDhMNVkn0urzgpD2pU
         g05VST04sybNVsL0mlNalI9h+7BlU5p3O2QQUBatbCrWtxrUP0eu9A5AbEWdazEMPZU5
         WV0VYqHwhQyRwSO1+OU+AOhcp5U4T499GTKQ/8ivBX4geqfrdApJ2RWDkXSY/Xu3Zir2
         QXAIUtoHaduGcrf7Tr2v10jHnH2Z+GttsfiFvhZhc0VGUdCIuAXiL27E3Kj/4p7xBmE6
         Bv+or3CuS3LgFpy4TizccvwxmIPgF3u801MfwUM5aWB2v664rA4aVyQKqZvwdliLkInS
         6ptw==
X-Forwarded-Encrypted: i=1; AL+hErHcFafWmdaY1O8XWVKAZfZ6V8YS2gD5keH43L5OL9Id6om9hMx7DcWgrcGMRcUjem+qcyaRab2n36mhzUJxFSt2@lists.infradead.org
X-Gm-Message-State: AB4q+uGTTolAivqsZBii/YJm7GoxhcVJyk5Ty05OlPppnTSSTCVS9tw5
	NxVzDdhIeVv/PLqfe+wmOinX69jbREcdI0TH7ePvyOtqBiXSandTrPvjtiijJLRdbCuWwxYnsmp
	M570u9++u2u/uy6Jhh0UeCFQUEtoodkg=
X-Gm-Gg: AZFdTZcF8rKxVYQwX9sDFJ0T0LfQb2Cf57sDxQHGu9vz3nutEYB20R678Xe+9XqF6gn
	yrp2U21veJPQy6EFptDv8TP2DAlLi0sqGtcfD8m54zKABShLXwkaVMvdZbS4Io3hjy9j2gCUr59
	Ip2aZKcqqk1FsS78NIRrex6/o1/atIp62POTBFzzYee2X7EsF70X6Sm9R8HrrJnDv7Ee2f8DJse
	1bW4T8O6rAwmWSsIXQu0jT2kRnIX+RcXamMHpNdhQ8MujKXP8T8el1OLsf9Z/ZXDfV9fThNCn+u
	UZ8XY4cLhdkKizO4WgRRiZjZDUhztaTJjbvta92KZKWlPPNDjtPMZvWJ2iBJJl4WWIFhZ2Gljrq
	rlWSvW8zCruSmMLZ6l+OLhLMicfdWzb11LBqTThi+0OrIi50nj5AQvgRn/HFcMyHt8drmVSgsYZ
	SCaoSTERQVkQAgRzKnQYFvBcR+mMhW88zf7WtpjanoE5jKtj3LBd9Qo6WDNgbg+9SeJ1a0O5a4i
	Jz6BTHQLoYGXTV8V0qkwfyRRWUcrrb8zr2guCxp4TfJaZXgic2bBv5O9ePjslA5nT2Lid7p6K9T
	4Fv+1lbaSqhLbaZad/w=
X-Received: by 2002:a05:6512:3d8c:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c3b855322amr1292578e87.3.1796909431511; Thu, 10 Dec 2026
 05:30:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210115726.68522-1-tomo@flapping.org> <DNH1QHQ00UKC.1O0I3H55CY059@garyguo.net>
 <20261210.220618.1920756906143909074.tomo@flapping.org>
In-Reply-To: <20261210.220618.1920756906143909074.tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 14:30:19 +0100
X-Gm-Features: Aa3M54qU6gmciCW3PDUKJJg_9isVYXVJ6IohpkKiyA1W6XHe3C0e8AThM0wCjfE
Message-ID: <CANiq72krWiQ1KzkUvEKYpJdrox-rWhHL0=rq9r4-5SAGWj+3UA@mail.gmail.com>
Subject: Re: [PATCH v1] rust: core_builtins: Implement __aeabi_uldivmod() for arm
To: FUJITA Tomonori <tomo@flapping.org>
Cc: gary@garyguo.net, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, ardb@kernel.org, arnd@arndb.de, 
	bjorn3_gh@protonmail.com, boqun@kernel.org, chrisi.schrefl@gmail.com, 
	dakr@kernel.org, daniel.almeida@collabora.com, guptarud@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux@armlinux.org.uk, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, fujita.tomonori@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_053034_254677_B83AE68A 
X-CRM114-Status: UNSURE (   8.47  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 2:06=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> The attribute changed when naked functions were stabilized in 1.88:
> `#[naked]` before 1.88 and `#[unsafe(naked)]` since then. The minimum
> version is 1.85, so we need a Kconfig symbol and `cfg_attr` for the two
> versions. If that is fine, I'll use a naked function in v2.

That should be fine, yeah.

Thanks!

Cheers,
Miguel

