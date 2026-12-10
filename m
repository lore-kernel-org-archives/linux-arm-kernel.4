Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CB6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vMTWvXW/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo4gjJk3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6QpSJWkEZibjWX8kgiRKknWIHp6pCgBf9VUwFaLqgvs=; b=vMTWvXW/i+q/P0
	aA7asKxQm5lRCv6pMfhfZXZaTafBy40+ePvUKwACGQ5/0Ft0UAl3+Ax/zp8i5wpr0HKQB92tITU+7
	mxdWMwuwCfWaIQOFyFbHoa3KgfShqyL2NR+kpcz9n3vznmdKo0RXrWoYGp6ybgP7Cfsh98JoRg+Ai
	bXM8ZgIJOzTeePt+5suoNthYip61F9EZPDKscHnkMOkLwdNyJ6n/hcJdxVxj26ZaV5VPh2UR2hFl3
	wozfnl2zGZeN4j0dBOget5+bLGgGPifzgrrf2+SnUfgzFqpQvhSd98lESnTniSOeTS6ayMc0MaVgv
	nHg4HPAjZihn8jz8tQbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblHs-0000000Gd1B-0QWK;
	Thu, 10 Dec 2026 21:02:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblHr-0000000Gd0y-0Q1a
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:02:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D5DB962392
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 21:02:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DB651F00A12
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 21:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936565;
	bh=6QpSJWkEZibjWX8kgiRKknWIHp6pCgBf9VUwFaLqgvs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bo4gjJk3qC7Lbcn5cc4R2zR2zB1LD0z5HaxiPoO/Zd1DDHvug17g/61JiNoxVx4j+
	 o1WKnuuBJb+tv3e++7Ab4DdbatgeGBzxRr5gkh2ffuAF0pvh3E4MnRcUxXqhjp1vFB
	 ZKgv1tWgHE/FIUcwdSXKyZ8Bl+MRy9V083mSZZ1psAFTJivLFglDMYtKCpMSjTKNtK
	 5stkf99ZPMP8zYXJ3NtscMAgXwBmdyghBawDAvmYYwRlvCyVqEnc4alrvxPRQl+g+l
	 VVKN07rScTqSUhPAFhdfHMcw/t2FZ7/Hh8yqH0O3CkN/2edcvllkZhB3q/cwUlYRin
	 Jpt5xeQl6YEUA==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so180655e87.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:02:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFfGYvVzMSYr5QhmniLnPUNLImy2ZQHQnfJZN5Si4Uukoqu+EM+9+/tIstIrOWcJiLtWkAZsN/qyuHshH0eixPX@lists.infradead.org
X-Gm-Message-State: AB4q+uGnPZEHjrxLax7Irnh+AxAcPol+62LW/9ayUTqKanVYWgtg/OiZ
	35P59a5rxiDGliQ+9up6mNAnLr7Wb0lKw0C9MDc2pV8xrHI6/184cDpmC6Rk+hJeen0h4HNzxei
	LtEMLKQ1IfS0LfzpbsbyIrYHG8sy0i7g=
X-Received: by 2002:ac2:4c55:0:b0:5c3:8271:7387 with SMTP id
 2adb3069b0e04-5c50551ac40mr110826e87.39.1796936564357; Thu, 10 Dec 2026
 13:02:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com> <20261207-gpio-versal2-v1-1-6339011e1fc5@amd.com>
In-Reply-To: <20261207-gpio-versal2-v1-1-6339011e1fc5@amd.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:02:32 +0100
X-Gmail-Original-Message-ID: <CAD++jLkNa0vm8qxO1xHv-2vamtObvCuSgYwZYcNWoYhm85S38Q@mail.gmail.com>
X-Gm-Features: Aa3M54ow_0OJEDsHSwavcnV2mRkN_6GHOp1X6_f6dmuHNUe4e0QpEfmWo0li4CU
Message-ID: <CAD++jLkNa0vm8qxO1xHv-2vamtObvCuSgYwZYcNWoYhm85S38Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: gpio: zynq: Add Versal Gen 2 GPIO compatible
To: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Srinivas Neeli <srinivas.neeli@amd.com>, 
	Michal Simek <michal.simek@amd.com>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, git@amd.com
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 8:16=E2=80=AFAM Vasantha Likitha T
<vasanthalikitha.tandra@amd.com> wrote:

> Add the amd,versal2-gpio-1.0 compatible string for the LPD GPIO
> controller. It has three hardware banks: bank 0 (26 MIO pins), bank 3
> (32 EMIO pins) and bank 4 (32 EMIO pins), so 90 GPIOs in total.
>
> Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

