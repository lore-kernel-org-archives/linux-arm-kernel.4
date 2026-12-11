Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30166606A698
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m3eZf5iN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Affw3yVL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ebhk3a/O6CWPrmSrda3Qlt3jMDjcR/SNoAhFMpvf8VU=; b=m3eZf5iNJtM767Fa077rz64J9u
	GwFsNca2U4EOTHOC92OZFGMx0z48cCc9WrvozInjwqSyzXD3Zl+ulp+0LRxFGTmj2fyK+w7SNtAfV
	mwiVMtVjx1nsnvkB9Jvwe2Wc99l8lS8TwffcLz1TA3o+VVh0NoFfz8D1sMyoWIBVDyRj0ZweUW4pp
	q1TduZ+obWKxVaR6f9LcUxLN8cwljdwX3VZZakI+24dtcURMSnedXOMIs2XJPPxsJutWrf/Oe2vMP
	e8kzjoXdnPw0H5wuuVfeZkXdT36tJd2cKklQNtjPy93VxKGzP/inmrrjeFMXUDiEFJnWqGriSrL2+
	mEeAC14Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc43m-00000001Ofx-0QAl;
	Fri, 11 Dec 2026 17:05:30 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc43i-00000001OeW-2dZL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:05:27 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso692084f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008724; x=1797613524; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ebhk3a/O6CWPrmSrda3Qlt3jMDjcR/SNoAhFMpvf8VU=;
        b=Affw3yVL3tDKwGKRAWdjRqDeESs5ivt1u9hajd5E7pXL8vOfUwbEmgBRpvbbRq3CRH
         zlsFTFDThVX5dvs/7oR3JboPVGw3B2lpyzLvnIRBllNolTAkyaBba9EUENuNMlALZAox
         GC6eNM23injijg7jskMY9ka/GWrmvvxDa1vTGaXz3jZU2OyedAzb3WFh2/Ndyp2OwI30
         8vhp7+oRZPYzaDwQkOR3are7bcyi3oT3tM9EjfdZK1W0c0nGEhnIwsKcD7iaEt4Fnr82
         F2AYRMv/mktYSBoLlZqSFHKZwPzGSH0ApFDSbjSAu6lEECPMCoqhDzf2I20d1ZrFSwpf
         mKHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008724; x=1797613524;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ebhk3a/O6CWPrmSrda3Qlt3jMDjcR/SNoAhFMpvf8VU=;
        b=vokFMoTvEXZLTPry2ygQ7BqSDCGeU4i4ZLZqo6JrhjI3ZU3TmuYkw7xRcdBhRNvczt
         a+1r6LVX3FTVJghatbhGeSgGlm/rrcj90aTBeFFSlkwSwETpf+lmu/K+maJPi48Iq+4u
         LccP6aXuR2bL0k+O9/aMYFcTQCCZgASHwR2OVo9x9Wqd3QE0qu/h/+2OrL8lZYx9FfY6
         aPMEr5UJkm644oRtWHBZl5X/T/s3IDeHSEALwt0iUhXq5JLp03lOBoKcnFFe1llnBqCO
         9I3eQAYae4BoPmXzsVotMC48qXSFStETnjx2YdPvlT+MjlK+BoOyfI6pz9zOwKo3oFLB
         CjcA==
X-Forwarded-Encrypted: i=1; AL+hErGMST5q/uUF9ptSEVWeWWrBOlCjPcGCcBC5YUbLG3nHH9xLdwGmhpHjv/0Ek63Flz4mav0m6RGU9i9a5GTUtWLR@lists.infradead.org
X-Gm-Message-State: AB4q+uGKmbWcClSYVfyCeZlmQYcu5uiWAHH8ZPyXcpceu26oRlZx6K2d
	O9dnsnXiSZjGNY6csORB1OM7cHsrvdUA2vVRUWrEzhRWAANxt8lJfi3f
X-Gm-Gg: AZFdTZeUhcHeWaxwVxWlx9x2EpUjoWmc/Sxoy39/nsZWZ4mlRt2my9hn0rUuJQAg7e1
	MUET1FjQZ3taLeTTQVbl+DkXdmdj7nw7DXuknw3k8G5xoweCfUuxYPRFw/lSidak8LfftBMfg7p
	YOYibPho769zeLAvfWgvbIO9+c/vjQ7s4ud0PGHaOFuHsn5EBG4WMKFuDvsEs+gk6Osd33++NTM
	fR406G5mBPRQSzSyzhvOmB7CJZql30Rz7JwEOnLBAMQQyFVpkljOQxml+s9YUkp/RFqJ4wwGfuT
	kJJ11qJ9P7kT7PoowqTmVRDrwe8E1uHYMrCDqeOjAMjsrcZ87EhQ9jn0GAIDNFT5s/FWILjICSI
	49UKlNkifGxdrtp0lC9NAm33XChDiDHM+/yM0oXCkL6LjF30PyD1+jUNa+CDlTW3ldTNxP2cHE0
	KyZPBG5FG9CnzjWTQzrukOdx47CPfAx2zVPWQZ6zi8shGScMVtDZ7k+dSdjuuAoRPEWad0FnFXx
	UrKItbA967zLGwXvnNCmmrws36dZkQ0OEgs++xD7Znu5Uh/twb6O+pp+EuMc0vhKbyYp/DNh+yL
	aiWZTwIAqfVWvQLddy6dYQE5RiPqMdAUWe1iC2TNQYrHziWDv8gbACzP+I+/zHQipuineI4rW/0
	Ehu3aPO78MMzFQie3bXFBPvWJkRthJUsGr3iyJwvZWf13j03a3zC/W7j4LzHkR62IEPEedM7KDk
	ky18pV+Pch0aCBNKtTof03cBYf9zOP2MBPSkCJDFi0fnqB8iNXHZUKBd+Xh02KfMK7EctJIJbZv
	kujYd1WzOvOOkT4MsOoFTa+2Od8VG85e2+cWu4hZ2oknOuOzDxW675yduGYPrQD6r5Ys2jfyKOy
	YA==
X-Received: by 2002:a5d:5e8b:0:b0:4a5:2e5b:51c2 with SMTP id ffacd0b85a97d-4e33ea6c14bmr5881438f8f.29.1797008724516;
        Fri, 11 Dec 2026 09:05:24 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm6291061f8f.46.2026.12.11.09.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:05:24 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Ryan Walklin <ryan@testtoast.com>,
 Andre Przywara <andre.przywara@arm.com>, aiyengar1990@gmail.com
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Arun Iyengar <aiyengar1990@gmail.com>
Subject: Re: [PATCH v4 0/2] arm64: dts: allwinner: h616: Orange Pi Zero2 GPU DVFS
Date: Fri, 11 Dec 2026 18:05:22 +0100
Message-ID: <xb9KDutKStGzF6YkqbzRqg@gmail.com>
In-Reply-To: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
References: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_090526_701429_AE20EB62 
X-CRM114-Status: GOOD (  22.08  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne petek, 11. december 2026 ob 05:48:11 Srednjeevropski standardni =C4=8Da=
s je Arun Iyengar via B4 Relay napisal(a):
> Patches 1-4 and 7 of v3 were applied to sunxi/dt-for-7.5 [1]. This
> v4 contains the two that were not:
>=20
> - orangepi-zero2: Keep VDD-SYS at or above 900 mV
> - orangepi-zero2: Enable GPU DVFS
>=20
> GPU_CLK1 note on v3 3/7: with 1/2 the GPU rail of this board stays at
> or above 900 mV, and the OPP table allows 420 MHz from 850 mV, so the
> 400 MHz temporary clock is inside the table here. The divider change
> is not part of this series.
>=20
> Tested on an Orange Pi Zero2 with both patches (900 mV floor): with
> the VE at the vendor rate of 624 MHz, 36 Main10 and 72 other 4K decodes
> at 82 C and above were bit-exact. One earlier run at 900 mV had 3 of 8
> Main10 decodes bad, for a cause that was not found. Control runs with a
> lower floor: at 810 mV and the VE at 600 MHz, 6 of 13 4K H.265 decodes
> were bit-exact; at 890 mV and 624 MHz one hot (82 C) 4K Main10 decode
> was corrupt. The floor is 900 mV, the DCDCC power-on default, rather
> than 890 mV. "make CHECK_DTBS=3Dy W=3D1" gives no new warnings for this
> board.

IIRC VDD-SYS is adjusted in boot0 BSP loader according to IC bin. Can
you check that? If so, it is maybe better handled in bootloader.

Sashiko comment for GPU OPP table is correct. What I'm missing here is
test which rapidly switches between all GPU OPP entries during load.
In the past, exactly missing ramp delay in regulator node or driver was
the cause for GPU crashes:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?=
id=3D29219e5254abb48aa98feb1b5d7e7002bc917cec

Best regards,
Jernej

>=20
> [1] 7d86907c33fb, 05006ae70803, e39ccc7f7493, ce0fd2bf5732,
>     e51eaff703b1
>=20
> These patches were written with Claude (Anthropic); I reviewed and
> tested them.
>=20
> ---
> Changes in v4:
> - Only the two patches not applied from v3, renumbered 1/2 and 2/2,
>   rebased on sunxi/dt-for-7.5 2a36207d0e7b.
> - 1/2: shorter message, drop the regulator-core sentence (Chen-Yu
>   Tsai) and the incorrect vendor BSP sentence; why 900 mV and not
>   890 mV, and the test numbers, are in this cover.
> - 2/2: drop the driver detail from the message (Chen-Yu Tsai).
> - Link to v3: https://patch.msgid.link/20261112-h616-zero2-dt-v3-0-1cd266=
4230c8@gmail.com
>=20
> Changes in v3:
> - Dropped "orangepi-zero2: Add i2c aliases": the extension connector
>   is not covered by the board DT, an overlay that enables a header bus
>   can add its alias (Jernej Skrabec).
> - Link to v2: https://patch.msgid.link/20261111-h616-zero2-dt-v2-0-88d803=
0fc975@gmail.com
>=20
> Changes in v2:
> - h616: Add GPU OPP table: use <target target max> voltage triplets
>   like the H6 GPU OPP table, so that boards whose GPU supply cannot
>   reach an OPP's target voltage lose that OPP instead of running it
>   undervolted (found by the Sashiko AI review). No change on the
>   Orange Pi Zero2 (AXP305 DCDCC at 900 to 990 mV keeps all ten OPPs).
> - Link to v1: https://patch.msgid.link/20261110-h616-zero2-dt-v1-0-05506d=
760f21@gmail.com
>=20
> ---
> Arun Iyengar (2):
>       arm64: dts: allwinner: orangepi-zero2: Keep VDD-SYS at or above 900=
 mV
>       arm64: dts: allwinner: orangepi-zero2: Enable GPU DVFS
>=20
>  arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> ---
> base-commit: 2a36207d0e7b2d347b502f606eb092298d296c33
> change-id: 20261110-h616-zero2-dt-acb4ccecaa0f
>=20
> Best regards,
> -- =20
> Arun Iyengar <aiyengar1990@gmail.com>
>=20
>=20
>=20





