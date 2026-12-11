Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C68606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LI77r3ry;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQcOIWbm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PXwQJfd09eufPfWhesFEaNP61RkCMd5NePVbmhNfFIs=; b=LI77r3ry0Uyjze
	/ADCp8W2RkE6iverqL4ZaapDh9PZTVV2goHzeApO2jsw87cYkUhXf4TiVkl62GYJojJTDR/aoDKk+
	XWnpg9nf9t5aursnFyjBdZZ/eFuG8Cbkg8NF5Gu4B7UIR1zf+QqTBVMhqKDHfrEXLJWdsBYMoyAiy
	XTKR+nFW6HuiPl2ysWs24h4k3j2iT2gvTcZ1H+ImFFyhixi9KZbrvKtKHHReG/cYuvEkIj4iXYl3Y
	PDA4VZBk+5wYLNAuvtEXWK272c8ge0dK8yONX+uO/e3qieVC81z2w2JMJ2btueopeqUAzreb39+Fr
	ftUR+g925sPmH2nKuygA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6PN-00000001pC9-13XJ;
	Fri, 11 Dec 2026 19:35:57 +0000
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6PK-00000001pBZ-3oS3
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:35:56 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so11602711fa.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:35:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017753; cv=none;
        d=google.com; s=arc-20260327;
        b=a0XQB3rCCOziwTTJ0rwxAdvk6GRsA5QAmbauqZNntgMIOoBhjI3yrY3P4NBaBKfzWW
         hT+Ih9rTctKkSGXebdwFRMCXkX+DhvCOUojk9byuG/4bVDHqQn8xmye8+OT/ymVEOUQv
         F7InNFF0C7HvV1f/TrQrGgWLbOOyIw/x+FpVEB67FQYDOe9Cl6ylLRCuUUWZCKc7tpv3
         v5WyJN/KO+UflsnrleD2oBKBBPhYPkENY2QdA3nl57t0scQOct10tpIL26854Z2r1nWs
         po0fLmlR5a6IA7D9oIWujmBha37WHMFfvCyBMmv9yFYdRnN/cYMNdrIQb5n2xspUYLJm
         Zi8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PXwQJfd09eufPfWhesFEaNP61RkCMd5NePVbmhNfFIs=;
        fh=McoNOdegB9rCbSUuwB1Go+lMHq/h6wo9TkyO3RphDQI=;
        b=azwijvr3u/wH1zBVcu1mjbXwZfv6jB0SGCCWIYcWlu5XeXGQosd/twvNEmrig/yLK1
         ZZx1VdZE7w9Lq2Fe8tduvn4wLowSnHBqugNoh0ehfgMcFoiQ3D2VR4HIA0Lmou8gdr/v
         qYaI8bO+Xl63eKaZbPAUPZR7EJWEGj2apiZZYGeqsIbj7E+e1IItvt2IzI+o4GWbytyk
         Mj5SmjyT9KrNrpaCVo3lA+kjy5YnqOAgIPM7iJmJ8OPsomDkfu+uPkls+BqMGFDp7yHm
         pr8CR0qngObB+qslt8qLDHoQOT4+JXJ2IL4Z4G7O/NDXu92PBdTfysA3vcgzpQkNjd6x
         bR8g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017753; x=1797622553; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PXwQJfd09eufPfWhesFEaNP61RkCMd5NePVbmhNfFIs=;
        b=tQcOIWbm1I1kN3IYwppW58iHOtPwkK8Mp4HwN6cORpbiwjkUzZE2pYSVCVtjfki7a7
         2vXPIXRhVXF3yyjSsFJ1LcyjLXxrlOyxyD+DDAST3eXuzhIJAyxYEsjq1R4jr2HBAqkF
         B75KDYeHROutW5O/QgfF4sDstDCMoum9QKlBrk4xh2q+fZR40nDOzB/eaXKda+moUDzQ
         gRAa6fQEL828+oY0yr088n1O8bwEjtewLfZEie3FjOeaA/Edwj/bpknyqg8Y3kZb9DjC
         NwuR+HmYrzQUYLcs33No9CisYpKO4Cl0vNtblXzZT8QEjAK+O3C7fq/+/UlEaGTTKhaX
         6i4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017753; x=1797622553;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PXwQJfd09eufPfWhesFEaNP61RkCMd5NePVbmhNfFIs=;
        b=r9Jv4Ai6GzJG/LgiqtZ3D7DcwIdcZDlIHRP6QAfaFNQrnIkdpVcC7EmhHrKbpCLBxR
         ESdP+zMECuktqU00V2ZYH+QHX3oCmnlUDzEllgWbSZU51TYZAfexMNroRh9h/ytp5DL4
         VW6OHA04ErHxY0u8ECckr93OeCJphVT97ojXA6ZQJ/S5fUIVNOOEaM5L/N2vTCk8E27u
         fLe4sMr2G55PX4Rst98NLlxecwTnYzo1PBAlV5jbOmQvwyY/KaESeN7rmsRyTAEdvqZY
         EvkvmVdbtpZ/38KfJtWfp+BhtGmwAjvuoU13iaSAHQl1o3jis2uoRXgI7noIEa41eLu0
         /wEw==
X-Forwarded-Encrypted: i=1; AL+hErGc3QPUGF6ZHkBdCq2LIO4EOA+M2rabQEEuVLYuW7IlIiof13r8noX16sTH35M5YitXtRnEv40wl3KtmupJRkcm@lists.infradead.org
X-Gm-Message-State: AB4q+uGdcwE03NpsxOWujIOAZPUHtv8WhgUH+XmPMrvbX+SbifdR2Goe
	JG1CEihoZocIXotmzQYsZtpMzU8d/l5rmROfqy1JiUyOEQtlzWHZ8zmXvk33Vh1+IeKKTk9RrEg
	tM3zsmc0HrXujAo66/vy7OLk1oDiNJV0=
X-Gm-Gg: AZFdTZcpVPDYVS/Br7fLWYl98nntfG6wVEoeyjiQZ7rrGs+1499mQIDyoc4pTJYTlej
	uTOY7o8qdjPGqtpBj1TUVOkvYp8mskDheGKHLNhu9q/yhe3iS0cAOn9Wh+b1YecxLPF3wyeTWQ9
	1IYwGwGErSNi184447zbSzwRTRV241XJQSdTF9HUbQ/JWJ3+EeU+TOSRFceGsIqeCr24e7BQ4GJ
	lJaa3RREsAVnGIRhKZWISs7654u3/oRnQkmzmRSXuINJC/tXHQoOcd+uq0ycUe3UqYJFAv7qa7M
	1vtpYkg8MNgQzkbrgvSJuDxJEB4WwdKfijqzNKAzsVOugR1XwVrPSZhF4H/2l+M5hduFn1zKiZE
	ysg9dr7jDJqcrVu4LjRQms2GST4Lh+HYhTVh1heaiq7HBg9qC+Z+ZscIDGx39rJS+f9X0fKQhP9
	pnDd5AgJjqLRATfwME2Oa7q4epuhNl8gDJslVHDY6kUgy1bOc=
X-Received: by 2002:a05:651c:a183:b0:3ab:1639:9a75 with SMTP id
 38308e7fff4ca-3b2ac9ce9d5mr8621291fa.11.1797017752401; Fri, 11 Dec 2026
 11:35:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211155536.916824-1-festevam@gmail.com> <axw0mJn6rK93onna@SMW015318>
 <CAOMZO5Cfsbj5YvSMNoaGxV0LnXJpan+iOPrzwn2vQeWVX2xSog@mail.gmail.com> <axxOOgt85PIwkN9n@SMW015318>
In-Reply-To: <axxOOgt85PIwkN9n@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Fri, 11 Dec 2026 16:35:38 -0300
X-Gm-Features: Aa3M54rnq24s6m3J-74OnSAjMLIKJZmgr8mox0XKmqQS0cQM3_jRgkDYYuoV_C0
Message-ID: <CAOMZO5AKXzefz9sfgrtg0NXdDiw7QYwZ5sR328fv7BMQBLvOsg@mail.gmail.com>
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank.Li@nxp.com, gary.bisson@boundarydevices.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_113555_323347_6CB3E0A7 
X-CRM114-Status: GOOD (  10.30  )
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

On Fri, Dec 11, 2026 at 4:25=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:

> If remove phy-handle firstly, which should not impact because only one
> ethernet-phy node.

I disagree.

I'd still prefer to keep both changes in one DTS patch, just like
Russell's commit that I pointed out.

We're replacing one addressless PHY node with four candidate nodes for
the same physical PHY.

Dropping phy-handle is part of that replacement because it lets FEC
attach to whichever candidate responds. The intermediate patch would
leave both schema warnings in place.

A patch that only removes phy-handle would leave the dt-schema
warnings in place. I think the DTS patch should make the complete
change in one commit.

