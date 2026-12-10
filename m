Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7D5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dFFfv/8I;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwzG4Wj9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oQFzjWHfl0yWflQKrxFkg0rb+bW82cVJugPH8kSaCAU=; b=dFFfv/8IhjRRi4
	0H7Vqi0b7ep4/TrwXsW+2iHOrv2PcmdZONhKSzb4AWomirb3ejI1jWHmuoE4bC9ahnKEUSdgsv2Uk
	XAXHha6dHHm349d/sc/ooTLh5r2ouSz4zgMc4J27JADEv6gGkg6Xn2g0I4EHD4R8WKqNqFUTgQYS6
	YHybuN3/IlA3y1Lj/tKvPF4tTxjcm9w/kuNRWPDtlnhRwGQHS9uLm5Wsi5LcV5mX80GYAQA/KW3+Z
	YMLZ/yRTqp7ITM2yc7KEnkqO0yhHn3hzux74F4Q4uVq87PkcIXthfPs2wF/VtV77jSR7KhhHErp8L
	bbn77f/UwYmyMZCFhwag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRnL-0000000DUQE-2DeK;
	Thu, 10 Dec 2026 00:13:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRnK-0000000DUQ7-3rXA
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:13:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 141156119D
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 00:13:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2BC01F00A12
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 00:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861636;
	bh=oQFzjWHfl0yWflQKrxFkg0rb+bW82cVJugPH8kSaCAU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WwzG4Wj97YIQwcLJHni7cXCJMRyXMeyJ/arAp0QAafZ5RVkOGF6Pod9iojR43c/G+
	 NJRkjcYWPqdNbZxlwBdrfAuCdXrQWoMdquMv8K2xcYk2TEflvsyNE3uX+yWvKFJ/7s
	 8bn2hQR+/KkCz0pJAw0StZifHEeao67LLHYfeQgRgT1REt7xFlm4fOGeLw277Nvybs
	 JK0OPx8rniRljgpgcV2DsSyZAl8BVbSHCD9aOwnU0ocoMj2oze4JyBytjL7mw1QrRa
	 gXk1LgGr7gf6xBIu7TClFiyOfSu+sG4wuG8iy3/x/ORS4Kbaw3gR/yUUzFfXaPMQYP
	 ZHsjeXQ5o9PwQ==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a4128725so1217684e87.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:13:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFr+5y9uvFLUyJr1aC+duybMdHJQ07YOWMFhDIWXF+0oXBI00Kg75iVThrClg4S17zGWYarnswylJ3hYaky0Y5i@lists.infradead.org
X-Gm-Message-State: AB4q+uEip2eM17arZyUDcE+ert/B9EtADZAhQ8mEKP5eh7vMeLlC45XQ
	TksC0pPFjsZsvGhbsepasZEO9yX0hY9exmGliPvLMWUVMM+Gi+3AjUYIVl0a7/cmhL7pw+GZ/Qx
	V2jeS2umUAhvLuNJV+9Bq9hxh9KL6ptc=
X-Received: by 2002:a05:6512:3441:b0:5c3:bbf6:48bd with SMTP id
 2adb3069b0e04-5c3bbf64908mr455935e87.67.1796861635559; Wed, 09 Dec 2026
 16:13:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org> <20261209163241.GR12361@kernel.org>
In-Reply-To: <20261209163241.GR12361@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 01:13:43 +0100
X-Gmail-Original-Message-ID: <CAD++jL=KH-iaM47cW2s3qC3KZFbMF7i74d3qGDJTMOc87rKj1g@mail.gmail.com>
X-Gm-Features: Aa3M54oisYRTbqxtxuT8dQVtI6Pc-4flm_3r-Fmbiy3GmNW8AjoymCM5oiEh-So
Message-ID: <CAD++jL=KH-iaM47cW2s3qC3KZFbMF7i74d3qGDJTMOc87rKj1g@mail.gmail.com>
Subject: Re: [PATCH 0/6] Move DB8500 PRCMU clock policy into the clock subsystem
To: Lee Jones <lee@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 5:32=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> MFD patches look okay to me.
>
> I guess you'll need clk Acks before it can be taken?

Yes, Brian has comments and it will need revising so I think it will be v7.=
6
material at this point.

Yours,
Linus Walleij

