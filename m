Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551F7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5CV3CEO+;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=msP6bgPr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=; b=5CV3CEO+NTj8CY
	R59LOGrv6S60SkZPtu6VtKyOKa9Sc72QIxmy95Feci0UJzbediXDYVg4KrhRkbKGIoolnu8EXMugh
	52VeD6sXoN1H0uVeKTGAQ/9pzrdS2bUUzhhG9sZlXkP0nL+QJtD1TZWueED3CrSz59KZKw+b+tWpw
	MFS9g/b1+nP2Rgnhyt9qMGM3gdivOMxxt7q04AsERXTPuW+RFgpHcm1FZqe9Z3s79kj8cohJrosCb
	gEG5FYrEch4bw5fFA+3gPscZwyGnz0rdoLWbrqAnzwUkVzH7xllEqk+Vru60PNXY0u8bqL37rY1K0
	koLm/5aWHw5hyeJmQ8PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaf1-0000000EPUZ-0nl7;
	Thu, 10 Dec 2026 09:41:59 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaep-0000000EPQg-1fSk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:41:48 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f066274caeso12193145ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796895706; x=1797500506; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
        b=msP6bgPrwO+T4Nih+ifKNHJ2MVfXqxS67RkXOhbKFlM1Yk8I6Hw/fyy4qoPNXoHVXW
         UnxdQ+Vrg6qNWQPnJGnlEB8oSOaZ88vSpQfZ9MzIzl6xVYE0LZzCAiTX49MHONN/qadx
         kOVTD+nR/MYTo0XjUW/1mt4mHv6WaDcaBVtKS1VH+PGwrycdXGlgwBUhXKZkJFyKtoQw
         QhFJKCt9k8IdjrlxcQie5NZy1P4OtsxcJDTubUyyURZwduudG0zliV2/Xymv+tOdRr1y
         8wHIZdCKly6CFeCq/qdiV0jwLLRtEbj60I+aoX3a0rx0IHed0jA5wBZZ4ysKIEN4IFC/
         usEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895706; x=1797500506;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
        b=txFA43cm1gREIwMjxNhzfyEanva3CukE0wDlUxvWVvzMLxHffg7c2sLzTKXnVp5US+
         InOPTLnLh39Pkshkpdzk+z7KAOOQaE2IegLyEx2LTk+H+N0PGu1fb0nA2e7gH1oD6kKw
         ZLw11CD4x09PFMjCw/9dEZu0VKdiN+tvaXzbcDTyP/0S1wtbM7N9aAVbdfZ+nIGuCLC0
         NQi0oE5yWjYbfomwMuQGXPjxjwAq/sRBM8SoGggS3GX1gb7Xcmw4MAJ51c60C/uyZwia
         KEZ+HNlMkUpAQf0OhRioxBnSD8HeXSTDtUuJehp1LsJg1HtLvX34t9rwXIzYXTrgrBcG
         E0DQ==
X-Forwarded-Encrypted: i=1; AL+hErEMpPKmHsOBUK7LM0CU98fXefrjhBArJ/nuoClwiGSBxw8Yoo02GyNAra9FmC+iKzEqOQpLHS8fBdqT2kqXdrP3@lists.infradead.org
X-Gm-Message-State: AB4q+uHU/qQ1jqOvjsZum0sfQMatCpn+gceIZlicR1VZGfn/4xwCS7Ff
	Ey4iI7bDUVJqHITo4Sm3bX3AikBQkSVE1LrIf6i19xzTaPRO0zs5s2jkM7J20624NQ==
X-Gm-Gg: AZFdTZdnRXRgB+blkScru0j6VVGCD7HkdsAtZGvFbK3Fnr7j89hPi7NKPsvbivnIE/4
	UWDSNbdTcAuQHs5Qvosy+ydgL3O/p/Tas2BFoOlIi7mrXL9MbebId63XrqEwYagvAkYfW0TVcJt
	Dys+UWzcEYJd2DxIgG/pAMbDvwFiSyh9TCa4APBza/1TihTvrDs7VOeS6XrhBpWywo2rWsBnLez
	d9Q7wM3tQoCfZ672sBPxIndnaRCBCtOf8Y6kq/FcxO1Bt8ufY5oIFwqrvj//NNt4MFV4gXlQoP5
	PuVGOy9gSu2pmIejXYz3xbAVT84/JjZfxWK/OGrJybqGyEXwlykF7hGcQbpGEj3We/7hmXyMHq5
	LZpAszbVR0Fs+qbLeQeXr4xeo/H0m9BIxizf66DaNUzSp3sjBnMuyxxVnvh/EH1ZuCxcUnhBhY3
	o9gP3XIYBh3FgkveuHJeOjaJaLt+xmpKMR1/iS6rSa/7CDysstKCkVwQU1ZdZh24/nT23ll7DOZ
	G/ZQTkraqcdr14i/AAEzLtyw/4+RRFgWX7Jw7cksVRRSOXNY2MpHV/FTnDDP6wVn5uDl4P/SXre
	IOkAnklntDUbFchi7dZpEMcGXXf13UGlbTruQDykBpacJWyJxShFeA9XD5C9swlISExubeM7j70
	RaPn+nI+EBlLegjF5OafY45I3st29aYLnisFuJZO9
X-Received: by 2002:a17:902:e788:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f42c55e88fmr54329695ad.19.1796895706593;
        Thu, 10 Dec 2026 01:41:46 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331b65sm36450655ad.8.2026.12.10.01.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:41:45 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Thu, 10 Dec 2026 16:41:39 +0700
Message-ID: <20261210094139.870791-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info> <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau> <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_014147_666876_5BF4094B 
X-CRM114-Status: GOOD (  16.95  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:24:57 +0100, Thorsten Leemhuis wrote:
> > If a revert is what happens: can I ask whomever will take care of
> > getting the actual fix upstream to Cc me on any discussions and
> > preferably include a patch re-reverting the defconfig change in their
> > series?
>
> Sure. Can you maybe quickly mention which "defconfig change" you mean
> exactly, I looked and was not totally sure which one your meant. Or
> James: do you known which one Bart meant exactly? Then it would likely
> be good if you could submit a v2 that with a second patch that reverts
> said defconfig change for now.

Hi Thorsten,

Arnd has already applied the revert to soc arm/fixes (2b7dcba3ac9b).

I think Bart was wanting me to include a revert of this revert in a v2
of my onboard_usb_dev patches, but I don't think that works: the
onboard_usb_dev fix goes through the USB tree and is a candidate for
stable, whereas the re-revert belongs in the soc tree and should not
go to stable.

I'm happy to send the re-revert to the soc tree myself, once the
onboard_usb_dev fix is in mainline.

James

