Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F454606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 18:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=31fwFZXR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUcfxxmn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x5uQ8bGIYBLx739OkBnlISPdVijwdC4yvOqtUaCI0eE=; b=31fwFZXRFWtGiH
	2GUsBFQI1uFiFyBsZY6le2ooHXUoFPortXT9coE/M18ftM+YT1iOp4YSUjOWsrS9LSz36i+oaVC7d
	1mS75wtcN0g4cvAgNi/gqNXXVw5OQwmzVKf/zV5DRVoti91ErcA3LX0VrzAufB2C3Xm3sDT4ntIf0
	/8/xUVBuCFEZadpYsUryfd0a3a4NxV/JbNxwCVWGI1K/fV03YVAxz4DVCkHts8AMyLN/bhAm7br2j
	yXvjjBd0JtxPhDf4CsjIKTCuFo/5rNXT1IGXVQgTdF5xv1MAAFf0uA6A4+tmCPp1BAMqhLlbbNdgR
	X0XE3PfAAw41xRbCTVHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSmh-000000096Kt-0sk2;
	Tue, 01 Dec 2026 18:40:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSmf-000000096Kn-1XUn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 18:40:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8A5345346
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 18:40:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B30F1F0092A
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 18:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150456;
	bh=x5uQ8bGIYBLx739OkBnlISPdVijwdC4yvOqtUaCI0eE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BUcfxxmnoHE+Ox9l1efcSxVtQ2BDFFKsM19f8EoAeZVKjDr76hTjNhtfnPjfle/p3
	 2RBh4ECdEJ97krW4lMrA0MZtQ7QQTXtlRT6R2BpWbr2SkO8DQSWubnuOcpglsm4l+z
	 3x5elbGDkuhRQHTnps/WMKYDHLbluU56wDXo4KwY4SDS4/hVEKZPTJmWhgf6IJsxVl
	 zrPZWiv7eLqa4DxthSOAktMIDxZrjBOFBeVIXgNWy1LzKqyLFd9/kIM9NDiHPYX/pl
	 rhNu2FPmlXwDEV7Zsqdrs8hrTgjhNrzV+rbdxl9AeAS3OQNf5GB+fcaxSjP/JJMsk1
	 fgzuZZ6g3PzwA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c31369ae36so5024577e87.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 10:40:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEjx/olft9+IW3Z6jq9wlX3WdXBuTk65QsPqJkzSyg0JCItj9AwqKUB1U007x1uyoAAF6eKU8CBeKpRcPKGLCjP@lists.infradead.org
X-Gm-Message-State: APuU4Z/UgfDQFeY78sCiB9CAt5v8lPjUJ2qEstpZDmf+/xD6vvMSoDUw
	Y1RWaMWqiAaofiFwZ0PDb85dpsPbm92nUkUevxiImAhoHqJV8mM0wTBz1P27b40ffZ/sjFCFfAk
	Ihgyfzbk3KIuZTvOUZJZtkFUbY8tcgFM=
X-Received: by 2002:a05:6512:2c06:b0:5c3:5bd9:4b70 with SMTP id
 2adb3069b0e04-5c35bd94fb4mr2261828e87.62.1796150455382; Tue, 01 Dec 2026
 10:40:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-b4-initial-upstream-candidate-v1-0-0cb9bde1bd30@arm.com>
 <20261124-b4-initial-upstream-candidate-v1-13-0cb9bde1bd30@arm.com>
 <179559694752.14607.4218343265884065337.b4-reply@b4> <1757ee89-1c08-49d6-9a85-e9b516c889df@arm.com>
In-Reply-To: <1757ee89-1c08-49d6-9a85-e9b516c889df@arm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:40:41 +0100
X-Gmail-Original-Message-ID: <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com>
X-Gm-Features: Aa3M54pQAUKAqKhxOmFuER_3IKbB2j3GdrTs_kxYSE_kZ0reCIvua2YvAo1Ps_8
Message-ID: <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com>
Subject: Re: [PATCH 13/24] media: mali-c720: Add Mali-C720 ISP driver
To: Anthony McGivern <anthony.mcgivern@arm.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Nayden Kanchev <nayden.kanchev@arm.com>, 
	Konstantin Babin <konstantin.babin@arm.com>, jacopo.mondi@ideasonboard.com, 
	kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, 
	dan.scally@ideasonboard.com, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Rob Herring <robh@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 4:54=E2=80=AFPM Anthony McGivern
<anthony.mcgivern@arm.com> wrote:

> Although the documentation mainly discusses hotpluggable devices,
> our device is not hotpluggable, so this is primarily to handle
> the case of an explicit unbind, for example via sysfs. This was
> added for completeness, but I would welcome guidance on whether
> supporting this case is necessary or whether we should simplify.

I think you could simply set .suppress_bind_attrs on the device driver
to make the AI review tools stop complaining about this.
It's probably best since unbinding is not intended.

Yours,
Linus Walleij

