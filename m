Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0426F606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OAuQVjNJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgZmFwBP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TjmflsmW3S/HAOUIWLloYC8ea3bB/cYYpDKpzKUBadE=; b=OAuQVjNJRMBJK2
	5+Y6TYPmTEYb0Z8OtzAH+wwP2RhcDH+KYtw+SI4v9gcBVsGIBljv9ljw7DDwxF8r282XnnPf3HhIX
	vrq1OplIp427VzFwQNBkcadDGcb7QxSWsoQDPRSJv5EwlS3ATX/rNp3/Ev8RVLXiuwo6XuYR1dIah
	i0q2Y/XSBBNQOKxBq2yOnkEazz6u+Zo1KwLn5rjgd5Gn7w8UG4FN6hKIRRb/4TYqjEKHSFCf0DplF
	WO+KUfwTCqgOtOTmXcKs28DzrkWx5Hjlww2v7zV6wUZcM+LXozmK60sgOhwEBqhLaXdc5B2yq1mq2
	VqS+W9I4o6IzxNM0rPpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg4S-0000000FjV8-3aR3;
	Thu, 10 Dec 2026 15:28:36 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg4K-0000000FjOb-0W9I
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:28:35 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-3869f03af6aso1207421eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916507; x=1797521307; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjmflsmW3S/HAOUIWLloYC8ea3bB/cYYpDKpzKUBadE=;
        b=HgZmFwBPSar+b3Gs/0vVxqxLnhrafOlMEMsV4M/3ek0R5w5iQAltDrQ5/fs7ktYe3E
         NQXu2EDakFNMfCtWRrRuNhRmnjYYPeKlUhgDNnwU8uLJjuH+8ehtsyeXWbRrMia7wnsY
         BnKYP83H0WqptHFnXbRsLtPux4KgAFDOFljv4Z3SsxnLhc0iXI+LLPP4G19OuP36PQHU
         00rPu+BJgnG/YM8RaHWebzM2cgbTF63yvhzXPGX/RByu8cow2OcFnf3sakGyNpksqRoM
         QCewwBteu6fogH5ZuQUyVpap8U/+Dg1bGB1ZYiUs8ZPBAWBzZ9Eny9lVrcudx3my5N3b
         EIng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916507; x=1797521307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TjmflsmW3S/HAOUIWLloYC8ea3bB/cYYpDKpzKUBadE=;
        b=ZIuKiA3DBcBE+J+v13vIHEQvEBk8yrSFLy98p/HFMVv/eBegI9KO659AS2fAibxmNe
         3KQuHJkZIqo0OPGTgJvQT6gNkUTcqpzxoYtduzjpUTbWgEf4b3Nc2LoZlQwZDCsAbGqV
         OsgoKtZcI0fBYXOuXR0O/2CLEiZ24DyFBaHf2dnRycRP55D2Qj4tJogYiBP+Zw4kEIoQ
         0qx9kYgosQz1nJemJbl4+rrj7jA1jgsSWj9V3f9a6FPn5QblSYyBjqSUFGSxfrnTpj59
         RU/mlctdyrmsUOI16UBKjPBDaNJbF+g5DpwLRxX0hMY99iPvzSovuU9TxizUxeSyLsWy
         TmBw==
X-Forwarded-Encrypted: i=1; AL+hErGgrfXYhR/LvSu+96fxtrIwtJaxCloha33OS5skGaPBJl+v91mlnIVv0nRVNJBCCYOkyREbxac0gLT7H7kGpRWs@lists.infradead.org
X-Gm-Message-State: APuU4Z8pBe0OT22NN8MXV5CVMNjIzMzs7ZqNtOWkox7F9kyXdqxOOPLD
	4Z24ySkFxY4WL9f7EAnXliSpLveBLK0YaDJ8STRI+c5G8KMHXHJE7u3S
X-Gm-Gg: AZFdTZcYgF2SlLR7iXJmoAIPjlyn4VQiM3N2xoxrgaJlrl2U83o5UIUcauD6MkfK/qu
	anrPrEeTMApenwpQSb/cjdsHxF9oz1s5ldDfhpjivMgSf8EYRSkSy0MhcsBI7pGXXAAE+Q172yR
	b8GIa3mugdAGhQCJlW+x6gMCFWJE3nR3jFx1FN7K1dvCB75DGGYXUcuP+1iE9GyPG4H8InS1she
	B3/G7DaYZOlRjg9EuwmlO+YQMjgL9IJirAHMaL+Z2JLOd4QLjrjzA9picTbkxDbvPD8PLIkPcfI
	Y29vA4pxIS6YcCNdWBehDSrsSTCZJHMwL8yuHhK8ShMlmPvbUnrFBREgOhHTSDI3XgUiUi+YCvS
	C+Roz8fd9J+XJfGqIzS38jdoaLg1WoHqiyIavsE93Mvaxkwh1+eHdyFrE8Re7z7SYcJwc/PqcQi
	jn96sYDKeW0ZovoC0elth0dVb19UadIfg0Jjt4LUw5CD5efRTIXmeIQ1MJGj7qKo0dVBKkfN3ZQ
	o4FFnLGc1ldg/PWpJhwWhILwO3799lFCm7dKu2E14mq8Lm8lPGbffxQ05IF1CrNHzH2ERtXO7pH
	/cx+zJKiwFS6H6TJ83ZHiiIY4hs0UDESb+QpFtggdPIaIQBJD5SZejIkKvnX5k+Z4W6tkFE28ms
	H
X-Received: by 2002:a05:7300:7c13:b0:36a:79cd:12df with SMTP id 5a478bee46e88-389ccb01989mr4428556eec.9.1796916506776;
        Thu, 10 Dec 2026 07:28:26 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm20780654eec.21.2026.12.10.07.28.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:28:26 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Thu, 10 Dec 2026 15:28:09 +0000
Message-ID: <20261210152811.1489983-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210130742.2028484-2-angelo.compagnucci@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-5-weihong.guan@gmail.com> <20261210130742.2028484-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072828_171244_B48FED68 
X-CRM114-Status: GOOD (  16.96  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

On Thursday, 10 December 2026, Angelo Compagnucci wrote:
> This partition runs to the end of the flash, and that breaks the
> second flashing with the Rockchip USB loader (rkdeveloptool in maskrom
> mode). The loader reports a flash of 261120 sectors (rkdeveloptool
> rfi), that is 0x7f80000 bytes, so it erases and writes the NAND only up
> to there and never touches the last four blocks.

Thanks for testing 2/4 and this one, and for tracking this down. I see
the same limit on a Luckfox Pico Plus (RV1103, also a 128 MiB SPI NAND):
the rv1106 usbplug loader from rkbin reports 261120 sectors there too.
Reads past it come back as 0xff without an error, even at sector
1000000, far beyond a 128 MiB chip, so reads through the loader don't
reach that region. I haven't tried writes.

> I end it 1 MiB before the end of the flash, which also keeps the two
> blocks that are marked bad on my board out of it:
>
> 	reg = <0x00a40000 0x074c0000>;

I'll take that into v5, with your Tested-by on this patch. The reason
in the changelog will be the loader's limit: the partition then ends at
0x7f00000, 512 KiB below what the loader can reach.

2/4 changes in v5 only in the SARADC's reg size (0x100 to 0x200, from a
review); I'll keep your Tested-by there unless you object.

Simon, your U-Boot series for the Mini B has the same ubi partition
(reg = <0x00a40000 0x075c0000>), so it would need the same end.

Thanks,
Weihong

