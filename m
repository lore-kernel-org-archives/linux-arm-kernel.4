Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0C4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 16:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kpt92yNf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGMLsrQT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=noI043snFv/RpiEFdXdVC2l/5IGqYPveNqaRsk3n83k=; b=kpt92yNf7HH0HM
	ykwzI/JnkHA/Kfb8Kp0V3bwKVQqrkYmMFQaC+ODr0senik8GeY+HQ2WKeJjtAN0pagTlrIa/oKxC6
	Fze49HjVtscikfxz3bB6JYLnyMLKFE/MjzKKxtMqaqnNs/4k+EBI7QPBT2kRAXkNatObzPc1rwJG2
	q+cnzWsLE4H6aCH0zIYPyP7F4+XxR5NH0WPafY0fs118IkA4J9zoxV5Bm2NYc4u/nFdiO4oAWyZYV
	2g/I9byXCOW59kMcHBingTccwbKnft8FF3oEx0Rlcy5bkR4zf3Dg9yf04vAJ3T+rQ+XfYw4h2Pf+A
	tRLQ7xG6vXemPJMgP+lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaEib-00000003jPG-17EF;
	Sun, 06 Dec 2026 16:04:05 +0000
Received: from mail-ej2-x03.google.com ([2a00:1450:4864:34::3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaEiY-00000003jOV-31rU
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 16:04:04 +0000
Received: by mail-ej2-x03.google.com with SMTP id a640c23a62f3a-c525c72af22so148290966b.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 08:04:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796573040; cv=none;
        d=google.com; s=arc-20260327;
        b=QD3bUgoHsMpduS3f1X4lY3G5I0Pv9m6y83sgI0d3V5H2lP9UTbNGGuOi7CihLSYOLA
         80UzdGn3ZoyXD9t2Ie8BeAJKfWRJfQAVv+szHpjTcCtLIif3tbP9FuA5X52SAD4alEDL
         CdJbYVDro/cO+eOEI+Z2A8sfbe7/Bs0nxA540HAnhw67WhghpCzRjDy1z8TRhkyN0nxP
         Ahymp/u1DdiD3o+XAFlcFtTWqnVhPaYdusDRp1u3MMYbynmo/UNbjwhzFHzTTJ4JuOh+
         ohnD4FdGf+QHLxoJOf10YBza2wEW2mG+66LEGcPxuelwlsf0vd3ldrJVi5H5PEpljJMs
         BC8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=noI043snFv/RpiEFdXdVC2l/5IGqYPveNqaRsk3n83k=;
        fh=5yNb8FL2D49fJZ5va3MS007Fj6PAVhlcjYmryhlvIm4=;
        b=JVmvXuY2n9v2l6Jg2hLyEcHH2mg1OirMnlUnvOI/YT/uiMhtCpC+SZTtYxOjDfGfXa
         t+mC7Rl+KU0xOrwVCWUhc0uuz4NHq3AO/UzQnxWmGrLhhqy0mFTCjW3Wl7tnllsFmb5I
         Kso7XlDbVu53gkdgsu3YuQHlgWVUqIAtYVA+K4QVuq9UYxbh1sliNDdAwnUKMcaV+OHz
         /nZIX/LNWcUzPrUK/WaYObCGFka00j0ZIs8kjC4UvvUTdEpBB5On1m6ru0gAH6EfSVQY
         T4XQuYGdhpOD2AXd4HoPyCXMK7OI/4p2QeIyfHeUwGRSX7bEcQ1J2+PmORzZLAgS3u6q
         nl/A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573040; x=1797177840; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=noI043snFv/RpiEFdXdVC2l/5IGqYPveNqaRsk3n83k=;
        b=AGMLsrQTKvctFrj4W7J1eC2JcA/haQ8soIJJSaDyd4rVMymXESZwq42pW6Qpfu2X9g
         xbxFOvoZyR9PfF/ZnO2DJ/L1U25eUGasl2hdLUwOxNryRTLbJIW6Ao7hUi0UxQlTim6i
         1paavH4rihL0pN9Df/ltG3Nb0eCXZJFD2aDGPQQN6l9cgMTqrmyjd/rorVslfmVnT5wD
         rDyIJ1jT7cJkc6DnRKwgaZivwUBRxK8L/YhI5xDJ6Ihr3iOeQeCY+sqmIZxtj9TA47gf
         zFFoBOKnnqe5YBMHkgB8DpgMO6ISqKZZZIJ/uF3+Na9zHtg0jwqllc9gPkRckIrfcOFy
         rWRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573040; x=1797177840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=noI043snFv/RpiEFdXdVC2l/5IGqYPveNqaRsk3n83k=;
        b=JrGXqK/VkJEmT5dhpS6t/J3JglVlkg1H9oHDn13dHqhYVRviCL8LW/hdGMzr8vMx4k
         rCw0XnQhn3qJKLq9aTPelPdwyR0gGWBu9JB82/3bxPfqIrM6+XdwS5UaGOCARsJqV1kS
         cFbUFfpxeoM1jDKAZcosXh/xJ90jTwCOjZCaj+h40frVORvi+GG/JHwxBglk2CFTY+TS
         m8SOd2Fxt/FsqIiehSqcSJ1EnL4avuR088oQ+/05Q/Ge7ePGp6XSl/cSF8qBJDQZpkul
         ojurM8tClYlnYKG19Io7z8+mdjjYqAR5NTg9G6XuH8kNjzJB3U8ZS9BfJbn9OlcSE20F
         lpLA==
X-Forwarded-Encrypted: i=1; AL+hErFm/Tx3TFCCbX2Ys0xh1Jyk/bhLmDAQxbojzXLsFZ1guw+Lk1lAMOosAqMGhsp2KAZVIwYK90nGWTglpYaqv67O@lists.infradead.org
X-Gm-Message-State: APuU4Z+t33zcb4VSECA22oyuW37zHVsMo76VON6R8WObYT2IORPHhnXi
	M1zn386UqsCGIlnZmsM6HeuTIgENGQuFCCdJWdViinPTGY9FnZphHbw4AF81wFVcZ1ST83cXyMC
	bq4v4xiXKmq5M5fidAL98YWCgaEere8E=
X-Gm-Gg: AZFdTZep9Js71jcI82OE9peunN2U2h8kArIxCK8G+jc/OvH+oh5Zl4w4YVz/YCqChnD
	lhRa2AoZswGDoSq7C6Lc8Gaca63rQk5T0I1cPnlQKY4CJvF0nEKrw2hEWX3AYEnUV+pO3pnzzeP
	lMeAo8MWaYedhpqmr/A9YURwxS3kmps54XI8cTY2ky5iiYQ/zjaAn3UMcUW8o9jw7IQ1/sEX0ax
	sZk4UNKwNpuJcXv+alvaDVXbpxKrGOC2jWbq94J5XDWsS+6WJvXEDpHfQahQssoaVNnsituT0YF
	42qTwlarultBpVKyYrYZWOnb1Z86PzJX9yRwaIEs7klNWj3D+CE02IEmSLTAAYR09sefxwsD4d8
	7eBBfcqcTQn62hNmnXk0wfJdtCY14uykrxeTT63QEJLyEm4c5JdvU2GJsV3xPjSgX5eZuSYw=
X-Received: by 2002:a17:907:60c9:b0:c50:62ca:6f7 with SMTP id
 a640c23a62f3a-c5262571017mr450922666b.25.1796573038590; Sun, 06 Dec 2026
 08:03:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123165703.667564-1-coiaprant@gmail.com>
In-Reply-To: <20261123165703.667564-1-coiaprant@gmail.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Mon, 7 Dec 2026 00:03:48 +0800
X-Gm-Features: Aa3M54rBFdKmw1MXBnbAvcuNgJNfAmBnQ2sJY-i794hs1O84RzxW0lLMbsKbuOM
Message-ID: <CALj3r0gAdahEMX6XWPoNDT2OAyAMO+cSFnqg0vAydUWtV8MM6Q@mail.gmail.com>
Subject: Re: [PATCH v13 0/3] arm64: dts: rockchip: add RK3568 XPCS nodes and
 enable SGMII on Photonicat
To: heiko@sntech.de
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_080402_853903_4BB7B37A 
X-CRM114-Status: GOOD (  14.16  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Coia Prant <coiaprant@gmail.com> =E4=BA=8E2026=E5=B9=B411=E6=9C=8824=E6=97=
=A5=E5=91=A8=E4=BA=8C 00:57=E5=86=99=E9=81=93=EF=BC=9A
>
> This series adds the RK3568 XPCS node, describes the RGMII PHY LEDs on
> the Ariaboard Photonicat, and enables the SGMII LAN port on the same
> board.
>
> Changes since v12:
>
> - Move the XPCS reference clock from the SoC dtsi to the Photonicat
>   board dts (Heiko).
> - Set rockchip,sgmii-mac-sel =3D <0> now that the PHY binding has landed
>   in linux-next.
>   https://patchwork.kernel.org/series/1180426/
>
> Previous version:
> - https://lore.kernel.org/all/20261023053548.1595033-1-coiaprant@gmail.co=
m/
>
> The XPCS node is disabled by default and is only enabled on boards that
> use SGMII.
>
> dtbs_check passes with the current linux-next.
> ---
> Coia Prant (3):
>   arm64: dts: rockchip: rk3568: add XPCS node
>   arm64: dts: rockchip: rk3568-photonicat: add RGMII PHY LEDs
>   arm64: dts: rockchip: rk3568-photonicat: enable SGMII LAN port
>
>  .../boot/dts/rockchip/rk3568-photonicat.dts   | 75 ++++++++++++++++++-
>  arch/arm64/boot/dts/rockchip/rk3568.dtsi      |  9 +++
>  2 files changed, 82 insertions(+), 2 deletions(-)
>
> --
> 2.47.3

Ping :)

- Coia

