Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2CB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 01:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MLYsRhvE;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ViIIq41u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=; b=MLYsRhvEUYpJDm
	hCF7LSwvlqRJcgAsCC++PEPxLZQWaoi5ykMzTbbykIoFBGYgE8O4p70vCfc5HUsbpbJhr+joWSSbB
	pL+9+h/4+XqX4Zjxe0GnSuTzNR2Q+AKIVxxYwpjJI1zpIbp7iWIfu8dZfhQT3gpJAfY47OypKp/Rm
	NuWZVNzmpku5jmIwn/zrs1TcOgY0p2hb2TF3IRT4MtYdKjHUqo53YPKw/KAaWoa+1huNyicvdkqjK
	ecpjRoaW0BVkUienfFPePXPRHEMGUcMayRR5flSdIL6JenKpYbv2GFCPcs6AEvOS0st6tjAE1GaQV
	/l2XudBZNoE5774TGheA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcv1D-00000005xiY-1gYz;
	Mon, 14 Dec 2026 01:38:23 +0000
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcv1A-00000005xht-0JeB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 01:38:21 +0000
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-55df91cf1e0so236791cf.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 17:38:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797212298; cv=none;
        d=google.com; s=arc-20260327;
        b=TVMU7XNdHgsP1/O6SEOKEsOEBKAz7jQy1eULsHdmLH0PqKCiozQownD3/xWS27yxyx
         te+kAn2JHZuw1EnLNVybaJjBcAXZcSSMi0r9AWGlxIrAIr+WDXntVQU+gTuYkk09zxeA
         SdeWsGFOoKar2yvMCzYSUpAhIH/VzkVgcuiHOiv+OTnUQHioIFgeWyZPzuvHWf9ChSm0
         Wj5qMPqHThGB3urq7vzMkAfLeF+hB3owkXqN6PiiF9vVTtHChM4KqlXivemTdMhUCUbT
         YPpFL1TJRCVrKV7LGJypdNHAY+HspXHQhwGLK/3pmXiRFqCu81OUGIlEQ3/O8nc4rKZn
         uUnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        fh=knSSkYfUa8XOPWRGY/GgAgAn9KAz0JFniKU+8D+dNrk=;
        b=EPB6Fs8ONlc8SBfeqm1XxPqxAER+N2bptT5a5z19abavCsxDEXn38NMBsMFJc9XFmr
         1V25vz4ihngwKPhhBzCe8I8Gf2AU5gKbYmFMM6keJF2G6HhHPdcwpjyF1TcChZP//Boz
         iSXAfFxDz9hZiPcXTuabIsBo+OeoL11JqehcPqJTUO07dKjQmMXBVN75RoekvTXBv8aB
         PuS89Bu2Oz+ltn58IJlSKAmMOV5kRSml8ctUqjIFUHJWfByu8deVRHXdV0qyg/W157U5
         6Bo8xbnRKmc4XwO6wa8w8L2A7jNZA0gjR6QhOy34A7bgsg9zTtqoSDHOuL8edTfVWjB0
         Wbig==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797212298; x=1797817098; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        b=ViIIq41urt8f/YKJZ5RghXd1jpI/ffviDYXzWZEBoGpBfgEbT9PoNgcutC7bgDfMyx
         NrLdUaLAD4UfKXziWorAmt2JupbUC3VhfIdCPw+oV6zZ2tYL+uIZ6b4SXiN60cmmOIpn
         QvIXrWaB9R0SlH6e1O8ah1163E9CuIcHtvQEsm5mGRjD/0Ovomj7l2TMnB3440Hqnte2
         QnQ8cohaliw4jD4FEfWoEOZhXAkFy4Oi0jVYFS7Nlpxlufm2/m6KsCd80C2Z1OsLiQaT
         oinYd24SWuRpQeUG1LHPrJofLU16X6DZdqkWlpHBSDuplYwjnjCQzA+KbdwgpRm+p1nK
         Paag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797212298; x=1797817098;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        b=y5UaFqVT+zvsGqYTZ95g1jXnCi3HMrZ5ZNjKRXxEARUyvUFmjJfOqDChYNLTQPeqof
         X52VUG2SNSyUwhiJ1Iu8BBuQkoEKpbZ6uUJ1QNhYslAg4e7oqjpgreQlkRkJ/jt+LoNp
         hsy6Tzn32WyYFRmzo4ZkOuUwSBXVtJWWPEsbd+9ffrGC+Owuli2++OyKhVC92ML7wyFc
         2WH+kHfv7CQDwHwkZwoh5fjopeZHU4+xT0rXMJT06fWbejbhlQ4Yn7Ea8qxsI37a3YVC
         AafL/jCCbY6u4DWaZBmrPwvuuMlokK5/E4kaQAyXslYgzO2PjdyB3s8XVyQxv53GtP5v
         IT4g==
X-Forwarded-Encrypted: i=1; AL+hErHsID047VNa2mAAV8vjXoEm1Xgm0dSCIIzP8MuhhJ7Uk4Bj1qSoRKIco1lfuKFAQVKNhWGSHnzjRKM7OAPHq8aA@lists.infradead.org
X-Gm-Message-State: APuU4Z+P9MNWYpqvoFmRN+kS/7IlHK6xPmCOtYSCUzM6wF66WRg8zs27
	zy7j9Mwz8tM4x1x/hE+o+WAfEiOi/Nxx4uPuzYsw1vetx0/VqA+ELHdCgcLgQm9GKKFDLxGBeBz
	yLDNxOBCORgrO2pTYQhq4WYD9ftsMbSHMebfuI/wt
X-Gm-Gg: AZFdTZcqYP0JGhhn9tGF53gqH2eBAvvDFfGDAJavODBY7Gb4rV9lTHrwUoncXrYmCAX
	RsFUe7s/C+eBQVWvS+dCzvpolDhL8y4E3RC4R0BchTmtCgZFru2M79PQbXqukORb9lRk3ZhbsPa
	AfdyvU4UZ+iFDK7gQ+QB+UfLiskuGTjRZveFVtHIqdrn8aK4LoWicNM0bo7z5r0hzU3LIZKO7hU
	nVTRXaJtMYOMO23YREhKERFKMpgxlfXIm25IJBhg/sSWoQ20gs0QXRNhpBFvVoKIJ0fb+F8LrCV
	Gl/bCwfmUKj/DQ09FLubhEo/yX3q+fMrSzRcNy8cqcTvXAz3zNqqWUOrdnezqQ4Vy8LeKk/m/o9
	rnsBA5WRYYqLDVCk2XMrgmrKDs/6RV02KmOvNAGQrkYS7WFBoX51KQkBL2pnUNCgDPIX/P4qVnZ
	LDgGM=
X-Received: by 2002:a05:622a:1b24:b0:55e:36f3:8152 with SMTP id
 d75a77b69052e-55ea6d32195mr13386251cf.24.1797212297340; Sun, 13 Dec 2026
 17:38:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261109080126.417161-1-irogers@google.com>
In-Reply-To: <20261109080126.417161-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Sun, 13 Dec 2026 17:38:06 -0800
X-Gm-Features: Aa3M54p_3x2lLWLch5P5DUE4ObeCzw6LOUMj0Iq51DSTQfguks3dA9Jbq2q7gG0
Message-ID: <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dom Cobley <popcornmix@gmail.com>, Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_173820_117845_226AAD37 
X-CRM114-Status: GOOD (  10.53  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 9, 2026 at 12:01=E2=80=AFAM Ian Rogers <irogers@google.com> wro=
te:
>
> Motivation & Background
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> Currently, Linux lacks a standard perf-API compatible driver for the
> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventing
> integration with standard Linux perf tooling (`perf stat`, `perf list`,
> etc.).

Hi,

Friendly ping on this v19 series after five weeks:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@go=
ogle.com/

Current status:
- Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
- All three patches passed Sashiko review with no issues.
- Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
  BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
  and another contributor independently reproduced the v18 multiplexing
  timer starvation on BCM2712 D0 and verified the v19 fix restores the
  100 ms polling cadence:
  https://github.com/raspberrypi/linux/pull/7671

One note: looking at the list archives, Patch 2/3 (145 KB) did not make
it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
message limit), though it is archived on linux-perf-users/devicetree:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-irogers@go=
ogle.com/

Thanks,
Ian

