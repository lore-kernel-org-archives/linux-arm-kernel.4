Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E334606A687
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 19:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gYBkm8g2;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lMnX5ETf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=; b=gYBkm8g2TWSnME0ycwnG3Nix5m
	cYdQT6uRO+03z/aHMgwKcuMy6kdg3iMCHnI9f8Bf5rdlRm18vqM9+6vlXQR76BqX8YfLP3G1YYqWY
	NmcNZdWuDjsSnbQ3UVa5IVDyHrWEMlFRgR2BQKn2FYmp1fodKRg5zXy1RnkwIHvrm7hd8vNygckIK
	fqdUJtlpivYhgcgUIatOAVtWEiHm5LkE6sUSPIBrRZeSgz+cWie39NTFqKXUwm0R+FbjuWHfKAQ14
	V1ioPJZ9FB0NN+xlcFhW5/21OU+ngd20UOJ1StP81L5sxpXTRR0rg0dhCHZvQ815uDqtVtfqTYReW
	SBmoFU2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGKG-00000002lTx-2JhH;
	Mon, 28 Dec 2026 19:24:08 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGKC-00000002lT1-2EIC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 19:24:07 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b8f515db4bso46922977b3.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 11:24:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798485843; cv=none;
        d=google.com; s=arc-20260327;
        b=QcVYpD4nrgiViBwEuq3vT8kpjk3y68dxWnCi6DFwOwR1xAiz2laTRBKL3qgbUFAFn6
         yo0oCEYYHdD+TFtEuu159INgaQzhsnlQ4hspSu7/3XAWu/hYPQux73YHTbvQlXkhqxUz
         H65FIqrOvTJU6bMLBsGfHjAIz3fGzPzC5Q1VSFAVIYmgOcDwZeoO1aR0dve5LGuSNHeJ
         ZLL8w7j3wTHggtXdTr3PU8pdDh4dXSwSMCP+N+Uk2a3zzo7yA5pAXKK0nPjNR2/KrXOw
         mW5Pg0NMmzPII3E/hGwCW4+tBRLFo+nb/kx9WrySf4AC9mk+WgWp73rhYUxNkgVlS88U
         Qs2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        fh=iYGRfrrIKC2nID8LnWZLP3A3Hkbd93DFUfnKaQQYci8=;
        b=nE6U3ExtaGzn2M/qeE5I+mYbBle1SAvzbyawzUzc/v3ziYz9xg+WCsZNI5pr9uLJrn
         lErWdT+ENFqSY+AXP/AiOj9CA3zUFh6SK8Dz8pdnccom8qp+I+ne0UGqoLy4AZFMY391
         B/UIXjc23lbXPHLVuiXI7hqUu7waFrU4VrN8veJh/UkDEkfvDD2DBiocrdRPhmJUNwFJ
         aHIzPK/rEC9QEMVRZt81J9Jxq82qJnO2xALug/BEPdA3AnjTJhlADv02Lh0tnvT/4CTW
         1vRNZq1msV1JOhTQ/EBM9KkLJ1iWtfzFTshgKZXba8jV0CnwRUmLcM8DymzyjoV6y9GU
         aX/Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798485843; x=1799090643; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        b=lMnX5ETfcnR6ElJvVJRUTmd6hv7hgK7JhLU5zkOagzfV2X5vs5pL4HZFJaIxKEPh/r
         nYx94Ng8rOt8nPbiD3g0dTDSjb73TLenRdtkauRMgKoZH34q7IKU3UhTZrVsWQf/SnfX
         Ty+fcooQ4MMXVcThyNcQ+2jW3FDGDJA82CZ3niOlil73/m2BZrhguXNqZjiuy2NBI1oN
         CnLeHCOlYqP/XBTo8+tUyNPT3qkHYuxQW+55vFek6BtA+Y0DQhuQUh53ftPHgOKG5svQ
         cx9qk616vp4N7P9z0auaQUjE92IAXUJgvz+7yy4Fb9Usyn+8CjpOHtq4ZT2+O4cyzuIN
         hfJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485843; x=1799090643;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        b=u4SVLURRDIBx9EYEuEhXz0NkuyOl1aPI021YkD8IJFGLGOh+c71nJqRhYktGGRE5XP
         dqbXKah3L6pmxeAEieukChs6l9FXLCS2YbmDL7629f3/jQdkITVoQ/oevA0FK/Q00os7
         aUuKmOQt5NbAsZMnfvAp1fWwjTaTtL4bJ4YoHy2+0HgW9s7hhpZ8/Cb9JCVFqHJ3cm/9
         UzCLwgwwnMskIRZ0KzHSuzFh+I9zghG1KhVcxKuUu3DorpdP0k5+cMvQSdSb3CM5aEnz
         nGSjrw60oll3pmbrUams2YPG8+TvqIAXrIZkEv6Siz/vd/EGE0qY8gGZDl4t32LLsytU
         9IfQ==
X-Forwarded-Encrypted: i=1; AL+hErHfQuMHHTCGM4juawtjQkmQxEj26KxQ4ZO3BsZw1XSi71EbV+8PpCrGDE3FCLwsXeXCNTOn26+sNNNkyweUfxG7@lists.infradead.org
X-Gm-Message-State: AB4q+uFW+148AwAEd1dlaAyQsxumLvtC4tL0XkmXTQmMj18H+VAhrsr3
	dAAvRVdbfrQGdiFVw287u9CtbaqP5RYzhSTQ4o4Nwst6wUVjAyVRkuzyPlv9wkpvRcN4uQTHqZR
	1g4ZW+dPXf24H6oCIEVJ3/a66JThUn9NxUGVHM8BVPQ==
X-Gm-Gg: AZFdTZfJqrcdn9aHFLXcxWLzbDRHJoL8pEsFPwhblHOP/76bAcmxDr5GPzi11pr/vjy
	ZJRO3DYxaNyjyk2sUZRHEy4zE91LMN+6QKU45UJeHkkhN8XIvMr2rZS1YPwGNYxVPOR0uycnuTJ
	3V1I+9nGZHoXl/3QaXtCGjVxDf2y2RGJXUHFMu0Zn6EL0FwrocrBrdtOm6RcWCZCQghzi3FfBzb
	BqohtyEdyCt2pckObAb3tQotP/e0pQbLFbIwfW7sPhNK4YgXqkpPfhFteqzK4ArmVhw0KFgXvA0
	ZQccVWMEeEnONeRB3vdgpxHpiMNz8gvVgRx5jBwusf3nws9+Qds4Uww7lGljRQ1rTGcdP4qdQtK
	3xi43Ymgh9PPA3DKYnkZM/aALcqon9X/ZPWEzUmIH8kwKhUT1dJ4tX92UHUIY3/9duzholU0xPm
	+1DH1OOamspZgaQRvr3hbKW4cwO6drYOlgQeyQ
X-Received: by 2002:a05:690c:ec8:b0:8b9:d6f:7344 with SMTP id
 00721157ae682-8b9193bc6e6mr47513937b3.100.1798485842804; Mon, 28 Dec 2026
 11:24:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com> <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:23:26 -0400
X-Gm-Features: Aa3M54rzL2pOmHXShGbMzJwD5WjOLSeVWrDuLs2EEKX2UFh11H9uKoMT09W3h80
Message-ID: <CAPGwodqfA6Mszidym2qnpsL-BYqKJmaBkomLjZ-md4oNU-E+=w@mail.gmail.com>
Subject: Re: [PATCH v19 5/7] accel/rocket: add RK3576 NPU (RKNN) support
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_112404_579526_7D1CED61 
X-CRM114-Status: UNSURE (   9.95  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 at 01:31, Jiaxing Hu <gahing@gahingwoo.com> wrote:
> Add the RK3576 NPU. Its PC_TASK_CON has a 16-bit task number, with
> pp_en, count_clear and last_layer_clear at BIT16, BIT17 and BIT18, as
> Chaoyi Chen confirmed:
>
>   https://lore.kernel.org/all/4f300b78-d96d-4d98-8819-dc292b0c9b97@rock-chips.com/
>
> Add it to rocket_registers.h as TASK_CON_RK3576, generated from Mesa's
> registers.xml, and use it on the RK3576. Count the cores in rocket_drv.c
> against the match table, not only the RK3588 compatible.
>
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Assuming Tomeu is happy with the register being defined in this way
(will have to agree with Mesa):

Reviewed-by: Daniel Drake <ddrake@baylibre.com>

