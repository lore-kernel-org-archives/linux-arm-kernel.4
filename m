Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC167606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vhy2tkVF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXIVptVI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=; b=vhy2tkVFFJx0SUKbtykJcOtZbs
	Xtep5iwKfvAJYNHMsOCT420DaqzSy1Ouu2OS/JmSP3ZRD9Hv9Xf/PiAiE7NBZPKMlHN5nr5G0wG9l
	eCAuvFmgsIoCC0tZu6lddh9jUzaOdScn1ql3CNF94UKqNz8DI/dj+DTGYor3tXKqg+1hlJOf8p1o/
	EgSziWBe+cG4yrLZ49jfmiyFvfmuphV+Pv1b4qchLpQG48J3SMrk0jU4Oyt9v1qKdYD92Z9eZ3cwy
	eeBNCGrbZi1GDlfja8G+LCtDgYtmhB6NGxH2/bXPBanubGY0V2GTLGG64Ru2y1rYxangliuMS+ez1
	ct+TsVzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRuP-00000001OuK-259v;
	Fri, 18 Dec 2026 06:57:41 +0000
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRt6-00000001Ojx-2sb9
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:56:27 +0000
Received: by mail-qt1-x829.google.com with SMTP id d75a77b69052e-53644b28706so18750321cf.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 22:56:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797576979; cv=none;
        d=google.com; s=arc-20260327;
        b=YwJ/iNQovSFaNegi2B6qxP1TuiAidzr1ynbIdJHn4r5390xCRVA6uljhCLa7wVKR70
         V9j7KVo1CexM9TqGefFd8b6g+Wg3JiqK5zv+/LCTbY3Ur2/5vsqfixX3sDxs1ZldNRAL
         xC/X0/XuVVQlyXBXQprfqcXj3otHp6uArB1BmYo9El6/kc2oLKp8JmN+DoxVrYnEKDd3
         zsXugK5w7VZ/a+iGy6mNu7D/rmvhdhPhBgBrTJChps1j2meGThUNhd79FlHhBLzmeUPc
         /SBEpI8PACWUxdnmcuSX5ee4OM6dMNLsYBTIznc7PpS5eFTZxUrSSB+qkB8lgsBs0hyC
         zc4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
        fh=xLMABBSSbV+JjPUCVINebC7ZepcsMacfgKHCfZ5mx8o=;
        b=WktdXjIEpRT027OYlbCiK0ySF7UYOZdZFslxPmjCTy8p5JonKu73ot3ZpYhfFwlUMQ
         6tmNUEebqXpO3ixv5cGGTAMAUzhQ2vKEc4OYVSxOT7rz/27vUF7dou+jAaNa10ONnsGe
         eNu/NJH6LatXXX9iimepc5RZmJYNdRtilBZ6+yvQ88u8WqP1yeOjoVmXw6WLS7vhAkWk
         ZZsfRaws42YEUMUNVx16lx4OlQ3p4jDN3Z14aKxYkOXhPv7XbJfBmX9rFifEVM4/rOal
         a1rzrX8Znku7cpicnXnqYQJMhvazVs8BribeLCCdYDGvYftTkY9RvfhcfKHdTBwr620M
         Aohg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576979; x=1798181779; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
        b=YXIVptVIMtDKJMNzSYyXCkHwWVckJu2XmUZWtTC5s/zt7+rRQtMwamBU0KCq2A3LOR
         rvumlBZgD727gxJ/2oPsLMgapsRCfj+xE9rfyOng2aSyXyUufPKzF9/zHYpxVI4TKw/+
         L9wrMRx/mXQI2RvevTRp51+mEmuwiQvGypzeESWpNJy1U2YIjayGZjnoLLGQQ33x2+T4
         vS01HMTtZdafyfATfqiHxkw1JdswtzSOVlJEMgBr5BMadbnTtfgnhy+CPdPetMGaN4aY
         1kcBRvCcKGGvvRN6OvrBUWZ9A0fgVAlz/5KYZd4yoUSMrUTh5UJh/Ej4Jhgpzn/b83QK
         dwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576979; x=1798181779;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
        b=cPNYSbRSoXb/NrQKR2oBNiSQjYnCT6G1nhljpp+ZyEcA9eG2fbJsPSxT3Wwz22Wt1S
         I+5obtCOt+WKK46atTE7rcnv4ONOCJi01FyLWW1GOJ0kgtRVkmlK5FG4Ha3F2e/1C/K4
         4Bl53HUP/EUEQDPAM1Dnt1875TajXc8AZu7Vd86p+qeCesfdJfI8OqrOaZrYjwTJxnT8
         VOEkvpd4OdmdsV4X97aowoT33b4MpUFkuB59nTSxlQ1wjT9GjU82zgMJ1nFYTdSqM9Iz
         2ypZ52OJ2oGL9I5u/u7r065iy/qJ2dhxyUcPNt+MLDF2LvSmbtc7AdUyWTHjRYIXelVA
         NFzA==
X-Forwarded-Encrypted: i=1; AL+hErF+4zQ8VeWVvnh8zputJMVLkY+yxA5wcljAo6f6dGLZCisylH6vn48mvfkFakN186dS9giN9xVLg3AnemvVpytt@lists.infradead.org
X-Gm-Message-State: AB4q+uEOXNa9Eszzx2rRYTRZt5Ehd/EkO6cVKagzFXOezOHUk+8N7lFx
	ZhyeFuCwa0iRSjVpDDdP4TmSBvwNs039rcbHKruq+hTvZOVzJFGL0/GRRa1FcphylpaskCTLnq8
	eQQRCTdd8WtK4WLBOo22u1DmVHJU4n8M=
X-Gm-Gg: AZFdTZe8aBeyuvOYq+1AkMFNiomsLinqOsLcFROtpHw+sGmsplrDwpo9rnGrXr4HDH1
	waRTuDMehAg/Jd2k4wg3UAQVinJHfA0QiCpC00Z6S/xvH2il1NHSLF0q+J0EWPjteRgKBjlsieH
	xHQsqutjCNBQgfc6SSrHVW3q145EklLC5Tj7dASo5EbVWmx3fbfwcTmRB9ko1GwamamK7T1CAVX
	0/YwqbxKRcGqlThMW15+dXbh9RSpnA8iHbAHfLJWs7ws0hUepyCOu2aVzFjF7COAQlkPW91TU4g
	wSraynyPBT8a8HMIvV42TKw+Q8g+EcpstfMiXfBhdFj8Qer3qQCu8ZGKH2Vu9E2gbt/7kSI61r2
	etdSxalCm/J9iIrTOmJd7T49+8vWQcWAE4FFam88dMjnoyuOOG91Ct9eZfZKrXd+RNsBdlaSKSR
	jhF5xxu+9AZS9PHcqrsSdp/fLmSRCgfijGhcWoF5tRFrxqAXFqQdvKPZEmUN3dz+gAsPbJkr6p
X-Received: by 2002:ac8:598b:0:b0:560:4178:1bbb with SMTP id
 d75a77b69052e-56050a5162amr80158771cf.51.1797576979382; Thu, 17 Dec 2026
 22:56:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-mt7623-sort-pull-tables-v1-1-258a58ff6816@gmail.com>
In-Reply-To: <20261218-mt7623-sort-pull-tables-v1-1-258a58ff6816@gmail.com>
From: =?UTF-8?B?44Gt44KA?= <nemu1.2500.o.o@gmail.com>
Date: Fri, 18 Dec 2026 15:56:08 +0900
X-Gm-Features: Aa3M54pTJ02w9SlrPPaRbAgT368IEX2Fw6SMbltvlOwz0ta7J0waBq1IIoS6adA
Message-ID: <CAPYgxok6APzxfzh7k0cV7g7i_TgrBLE42XxeXJ+L1x2ZnziJrA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: mediatek: mt7623: Sort the PUPD, R0 and R1 tables
To: nemu1.2500.o.o@gmail.com
Cc: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225626_372324_D589588D 
X-CRM114-Status: UNSURE (   7.18  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please ignore this patch, it is wrong. Sashiko pointed out that
sorting the tables makes the wrong entries of pins 108 to 110
reachable, so pin 110 would then write to 0xc60 instead of 0xd60.

v2 fixes these entries first and then sorts the tables. It also fixes
the same entries in the MT2701 driver:
https://patch.msgid.link/20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com

Sorry for the noise.

