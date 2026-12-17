Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC1D606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NYabE3oX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umXEQQzf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=; b=NYabE3oXeXXsaW
	FszS6Fj5EptvO36lqa7lMRhlDhAl0Og+KwGxDIBFpgSYt7ThpdjlQw3sDutrr2JhAI4rhr59cc9sH
	lWy+1g/7JI+7o3bldE18FgVvJxuqs9emfCMRcBScEvByOvlPGg9rZgZPOoKfWJFdWxMMlzWqUlgR6
	CoWl70NATUNxCrm5NNJlLuaN1gAjWSQdNybezznMlmRpPHPXqRZalrnxsubA2EW/MWzjIrV/4twS1
	UBDabADmrzMYWNHXF+YRO+kI2pXx0VCeUxIptSZ863z0HdTejfB21JxqRsSsSuFOBKiEmDXRytbvE
	X/lWIcbQqs2D+plcS2QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7S5-0000000GAKs-3pAo;
	Thu, 17 Dec 2026 09:07:05 +0000
Received: from mail-vk1-xa31.google.com ([2607:f8b0:4864:20::a31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7S0-0000000GAJ9-2dR9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:07:04 +0000
Received: by mail-vk1-xa31.google.com with SMTP id 71dfb90a1353d-5f03f54a003so335836e0c.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498419; cv=none;
        d=google.com; s=arc-20260327;
        b=MvB+2Lm+bgiIg13YM5uM3dn9PLeG3xHTE12JMmTPe+qTYRaatZMtc9QZR+Lt0ipAmb
         5LOsKA+e8KfbZIqUvM4geatHNoFVbLhaUvPRyuffn+V2g269OFgRMpddBQVZatu8/NwN
         rwwbLyJ6zJ7rwyyvNwR0X2afzHKsaGT1oShoCyDkjF/e9wuhj5lB690+6uZtR36dkCtm
         fj5vWheiXFt7tUnSOLcgu1kjChNyyR3groFCxj/S5P9iif5IuiQpQbx21kttN+LpMAui
         5o4/xdIctlJQ0b5cbv/+sZyMLU8N9RnVQZdqUzRQ7pt68/xj/cTPQljxjWLY8lm2Wqfg
         8RFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        fh=oXDlf24M23vVvXK1oDSMZokktHLpOYsNAZXVOHvPalE=;
        b=Ku1HXzM3IcL6qeN6U3dICjAZUYh1/G3wJ+ZvgBaBamH71uLU/bh1MhH9enCHBAtcal
         UImXhhwATZTKn3Y1kjTg4VPsX5u+j380YWAY2Y/ifhgPsQ7r4Ph9BEfXJ7NWLVL6XJ8q
         4dUa6j7HG4MASbZmZn0ya0DR6fMY+YR/urSYyoNpouj+/uBu62bO91tHKouB3zR3aKlF
         Kg8isXGmiOIu8AZsFD6TkOrkQ6I1FwgpVRB/2r3OhwbbSAAUCMxqQ0ebX8x1ImtMgSbQ
         vIPD34y8oK6OT25QAHw0/EpuYr98C9aBJuoduGtO3b7kfc1l7hcDnkUGzlKCIHFwcdBE
         XEEw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498419; x=1798103219; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        b=umXEQQzfMQ/C+EDX7y3SoETqlmGYkGYW2XTgNxaAq+ZET+VPkonmeZrQuJpF7Qa9r5
         HbKSLwiFbbhPqXGCsqkM+xgIk06iqvayhTI6b+zqqdGaFcnsYIcRCrymOoiWbC9Y4TeD
         ZOasRC+/dsuKFQSi2t5dk+JQU0arU6+RYunjYiuRbxrMURasISgbru9IQwXYHZZ1mzdu
         CPml51nm7UR0zUlKkfdE1spTKSB0uubKzXCwUwasv8lhYuiNBpR0arFqPsFewcALgeVn
         xwDnHilmPN8UBm9iJG+tJfh0abzXMP0AtoCZQontugERsbBFVwSG/r53M5iE1w77HoPG
         I4ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498419; x=1798103219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        b=OVAR+uuiGGSDcKdkxEaHCYzX0QdezjPl/JAwQypsu0CLDkwzrDb/jVScsT+6r6KFPX
         UM7jx3K96INWC2oMAEvEkhcKTnvnspMQ+lfDHYWkmO/trrcKvO4lrMFKu/zDv2mcU9Nc
         F/VH5KlGN6COqF6C8w2hPpr/oeBMVu0QuTKZSKJxFDadYSQqHFbswQ0BI5Kl/NytEIL6
         ijZ/ta370SfFtinZw+/nDmQRwmWIuQVxMTJzge8dELUbxCS00oh7sPOboiMZjYT5EZor
         syORL2RTT3EmVUTuQQlXg5/DJTAW9aMdhf2EWHOrCgQejTcNwZ0qyvotcpvHT7N3UAVU
         OvAw==
X-Forwarded-Encrypted: i=1; AL+hErG14tm/V6WcbwGF7hdKczDAy3eFhTjRQOZCBzhj2Zkmdh6+lsNhq002njV80adeaCuyeQgSNEM+75AEC/yRwBsx@lists.infradead.org
X-Gm-Message-State: AB4q+uHbGfZXF0wYHLiRx+8/Qn1lEAgzQFziwSq/CmallCuFea05See6
	u7ppJ2QaUpR7MqOm3GnepcFH5qeUp3Gmi96v4FcZraNpbjyU2IS+ToE4fN71QZV723a575PGSvw
	Zjj5eF8gzj3mNN41bbZ64YRU6/uFXXyI=
X-Gm-Gg: AZFdTZd1EuV906Qu/FbFsJIGH+3cYiLGVroHXg3wGazEVyCpBhN3EZ47JlPygcZwo3n
	gpXdWjmkS4ymYIPURKxhS6fXFEKJFWb4D/OLsjw0Li6oU5eEChDU8aoF8NfZTgaCRTUuLuVxRUZ
	6pUbdTdNaPozWW9gKfISC41rTFkzjJbG2AMWakSlw66xNUL58VdtU3G2cjuCzSxwq56732FV5rw
	vKN9kHUBUnn8b+BGep1zgY7LQjp0DLabQqiVzerJJS+l11XC+8oE0gBC0/yeNL8U2Hf73MbOI04
	ypDpUw9hgbLjDghOmgc+C0Fym2jvba9v/bOCwrnYZjkQCjszsmEPrB3U0mMCffMriuH1d2p4wYL
	96GbSrz4/psgTf+XjWFNS9wJDdGQlOuFKxin1WEf/l9x7x5n25u0X+Smr7VLl8H08b/oH4Zvzc5
	lVKld5b9x9CUWcgR+3k/XP75Q64NFzHT4MOcqSKW9/kR26cvwZaTwnpdsqXz15jaw+m4Hy6pXpw
	N/QawbqxLKN5Q6fCUuZhZG4UMWDS7mnhwFRfViOWmsddwQM53bc
X-Received: by 2002:a05:6122:ec6:b0:5f0:145a:1b5d with SMTP id
 71dfb90a1353d-5f1bfb7ff9cmr282994e0c.8.1797498419401; Thu, 17 Dec 2026
 01:06:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh> <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
 <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
 <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com> <2026121720-blitz-tipoff-3424@gregkh>
In-Reply-To: <2026121720-blitz-tipoff-3424@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 02:06:48 -0700
X-Gm-Features: Aa3M54pnlQuRTpFObbtB6gahHjPFi6aaKkwO3GxHO-c58XB0_LehhZtJmXS3EGs
Message-ID: <CADvTj4p5+dZs77-145BczZiqF+Wx1_2omsn_mPC-wMeGFncFWg@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fei Shao <fshao@chromium.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jisheng Zhang <jszhang@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010700_678852_7A3BEE1A 
X-CRM114-Status: GOOD (  15.57  )
X-Spam-Score: -1.9 (-)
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

On Thu, Dec 17, 2026 at 1:50=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Thu, Dec 17, 2026 at 01:37:22AM -0700, James Hilliard wrote:
> > I'm just really confused why isolating independent fixes isn't the easi=
est
> > to review for maintainers. It kind of sounds to me like there's a patch
> > management tooling limitation for some maintainers that I'm maybe not
> > aware of that makes handling isolated patches more difficult?
>
> The "limitation" is you throwing tens of patches at reviewers without
> giving anyone a chance to actually review them.  And not helping out in
> reducing the load of the other patches being sent us.  Again, slow down,
> there is no rush here, we are all overworked and this constant churn
> just makes it worse.

I'm just confused why you want some of the independent patches put
in a series since doing that creates a lot more churn which I was trying
to minimize.

>
> greg k-h

