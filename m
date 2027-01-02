Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF733606A684
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CJP6MNCi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wn0hK/Bx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=; b=CJP6MNCia2DmdgfB2WcES/UKzw
	1V4BI3sP9N5sjb/l+BHy1RFVPXyeIRTjQI60yue+Zhm01w+VuY8Is5xVS5DKMMr8KLQHE73W1aQ1L
	bRueZYTEEUD4S7N+7uD8b3Tn6L8NgPQQruI7dVLQLW4yHbhxp3jU06EilpKJ6S7faUufODmyFh1SW
	Sw/DqtKBC37CAG2gPMmvYXI78MaPGqoQ4OncKLTucJCKT2dg0cgaLGls+htCaA/x981XfwJR1kiDp
	Mc5Q1NDhbqu2nPKwQNUT6Vw0AfyK48/CjaoxbAhBijwELZOXkm5Z/3Gn7V3+h9lWOJ8I0NU3KqyWk
	O5o5ax1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzpj-00000002c5G-3SKz;
	Sat, 02 Jan 2027 14:11:47 +0000
Received: from mail-oo1-xc29.google.com ([2607:f8b0:4864:20::c29])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzph-00000002c4e-1b3a
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:11:46 +0000
Received: by mail-oo1-xc29.google.com with SMTP id 006d021491bc7-71e0105c82aso4872814eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:11:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798899104; cv=none;
        d=google.com; s=arc-20260327;
        b=bMfyrHSd+Zv9b8HGYgmvK3tJzydPBlISFlAMyoL7z2D4TilQ6im31hNMmhmVhhQ+bq
         s+BFNT7ds5aroITXz19RuPphS7ekTGXWwQaYaajSNwcfPsnWItqAJS5kReWbE2l5glTX
         mzrCivor2McoIPmP+8ucJksTLPf75rXNHH040hRgpw0QS9cq5Bdd2OQ65cKhH0FJA03p
         qW04MIB4LKgVRDDUB+i8Ua2ouDHmLiEisBX/h3GfsNq/sFgRamyt5pY4d+qnxS9GALDx
         u0vYx4YSSpwWtvqxKWSHxvV//51zjqos4hesMK1BviJ/9/jF/24nJ+c0MAp9cl9yRoXX
         bkCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        fh=3BeyxIMJGrdHcyliJM6Lm6zgLslpaQHq7orWC2Li1sI=;
        b=aKoyLEgkcvdarRp+qSjARce3Xszv+OLEoYcIesrnwqs6FeeF6J+BDg2hW2wCm750w2
         XLkPBGY2x3dmZw6mVsW8Gum5wX9iZEbubD4evb/qNY+l98D6vQHZXASJHvyhTVcrB1HB
         A+f70V0+SY8ZBC8G7lMMgyjH0i2mw3prq/W7jPMWiwMzRpJI3xklZdshAWQQgZLOaQch
         kuSUIpvgftRU8ccLebIBRvZMim69Pggzq5YLtujljczciHWS+fHOR1qfKPjawj41wGWF
         Pc300V2tA+QdnA7+mkbRb5ovyeTZsBj1kgK5fMWq9iOas0B2kOWy2eR3EtQSoUXcHiOJ
         QsSQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899104; x=1799503904; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        b=Wn0hK/BxfZExUsIzjE+CAG3hSP46YE2AGSUALchMurBu3hcfxFQR+d6rhttFnAHuUd
         PegjjZid7gogyyMdNyMm9AzFZWHE25Is9Ao6G3hHlqtoTKHWP/9VI6OmkWcZv6Qx2sA2
         3tEPP+px2ZPmIhKlDj26s0A067AxYJVozoO78hN0Ecisx5ZRjCxmEpru2PF5nDpxL7Lh
         PqvPRSpOMtWgcZSJs6zUNsE85Bcs1Iyf0jDWr+ARrVk4ZoSkhgp6Xj5ztLXDIlnKjv2B
         Nt9GQXYdyrS0Y/9fi8li0y6Q0mMBzwJh55PcJYJQZC4EL4nrOUjIgHKMkoXKQi6Fn/yM
         5xpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899104; x=1799503904;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        b=sTSLyQKSCykr/Fa4aVnGWZz8Nzges3wDwQqHzaMMKwf/88gcWAgEnbDBmgyNlx1Y2k
         hkWW7B7TNWwv67lc7I2WRM/Wl7KTdlZU4w7v8iRvdT2TdpIY6/tQjAKUdmzAuemEROrf
         PX3zKE5MOZuWO0iVywhhdEdRr3TDz9U87zXUREixQO9hkNLrjUDC3Ji8k2t+ZgikSM5R
         bM8Z1lE9b58RxuedNSpP9Dum5Pt1U8sLdwGemme5pEStAAjjiiRTpP3u/c9CYSVeZI1+
         dtYCkHuz1ALtDMWaKzfqRAAr1v8fO7ca/ygNVJQVhOQrAcwRcWZ+sgGSc1IrjS0XZ8Af
         bo1A==
X-Forwarded-Encrypted: i=1; AL+hErHwt0mZCMFdhii8ZTzVYrOd9Ag/kz9sxuyTYxLmbd94ulkTUJSnRtRwL0xfnF0AxEs9x+9V7ikIgozM9rYt3EmW@lists.infradead.org
X-Gm-Message-State: AB4q+uHU/leKNT3D4u9gTsoEckhxqUNOTwReuOp8OkMutBY3pr+w+kLu
	Z+vojPxvcNCce9xHItaXfNLagNWrn+8A9deht9/rENOS96ZG93jQUEWFylULHemtM7cOp2ZPGpQ
	haGVRkysild1ySrjlR9Lc0xPU6X6BzOs=
X-Gm-Gg: AZFdTZcw8dVmFU7QSsfBFJnJxyRTVyi7uG6iEw09k15E0PPr3gprIET9RNf9/BI/goM
	dLL0cMK4yFk/M4IHVD/aQbMyW6kaowx9WxSUEGgwbi5tb5hOQknWgWoLt8PW7SGwrzPa5VyNltv
	0qqpgtfOM+jzebX5pOLGkRAz1xLn6d+EQRS8vW2K5YoGw5SVpkwYwyAchC+KH2PpEwLkiz40R7L
	RDbqXSpd0NpEY1ezyy1Q4MS21h/iXasKSiVrvOUG9MentOPydvmyga7QGBM/fkIbFNmzWmN8Y+J
	IQG34B0MorVxMLZtHtTl+yDIqcfdBrpNim7PWfEhtw/kzG/9/GPKbNowf8ip4K0yFmFC0UFM5Cd
	Yujr3fQAAF3sr+eB5TY18PwK2Z+SOiH229fxontC2+jQFtkmFYaKQWcdn/aofPxvRPYk8Cleb0b
	nVvsGlKEfQinYCek/o/2McvMbpUgwSlw0tsC8Ior5/YzsYTvXoBVSS
X-Received: by 2002:a05:6820:3385:20b0:71c:2198:c597 with SMTP id
 006d021491bc7-73abd9df875mr20276342eaf.8.1798899104315; Sat, 02 Jan 2027
 06:11:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224073316.285601-1-hjf3108@gmail.com> <20261224073316.285601-8-hjf3108@gmail.com>
 <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
In-Reply-To: <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sat, 2 Jan 2027 22:11:08 +0800
X-Gm-Features: Aa3M54p2U8INH3hYYLnAdpAQcoqk5VSDPN4WwSFpdwsU6ypWnVQBeYA_l7aQ9t8
Message-ID: <CABOQOSVMYsEnfz6p_T9_46Mit==6x70o1HWvHJw8fFqmp3jWgg@mail.gmail.com>
Subject: Re: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_061145_448591_98DA8B1A 
X-CRM114-Status: GOOD (  15.81  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 at 01:28, Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
>
>
> On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> > The BCM47622 has a PMC3 complex with the Power Management Bus.
> >
> > Add it with its own specific data.
> >
> > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
>
> OK, this one will have to go through the same tree as the binding, I
> could take patches #1 and #7, or provide a tag for this one, which ever
> way works best.
Thanks for the review. I think the tag works best, since the binding
it extends is only in Lee's MFD tree so far.
> Acked-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
I take this as an Acked-by: in v2.
> --
> Florian
>

