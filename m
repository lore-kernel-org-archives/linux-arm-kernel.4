Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67163606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lpv3Z83/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AOaMDuhg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Fm7Y6So17a98wgfQ7STFyzOFtKuGS16QiBnMYCvcako=; b=Lpv3Z83/zD5B1M
	SxqcbehG7s+LhmenDiYTeRWhisN+qCtbdBjd7eK5E7kmuilRnNSeCJpOe1kL549nL1DQJb7X2/KR3
	sxAkP9j0gu1TnMrIPVptLEZm39uPfqezwRalDTA4uZUg5yGdsWDww3TkvskS0fPiISsYXDhv0T3xq
	xNOQU9TTXMw3IhlZ1YRe/mN/dh3kMtw1BsYGfNqdtUC6suGDw4ZxBSsJp7bx6b7wMJVMGS7hmEMiG
	FZu4VoWyDor3/0BIUnrAdNbAQQSEwQrnHxK+YTp/Ur2hQ17H7IksYOYSbij8kNJV54Zg4wJM6MOLe
	neM8ZsLCy0wZfruHxV2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWZa-0000000BKIT-24jG;
	Tue, 15 Dec 2026 17:44:23 +0000
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWZX-0000000BKHL-1WdK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:44:20 +0000
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so10016691fa.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 09:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797356657; x=1797961457; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fm7Y6So17a98wgfQ7STFyzOFtKuGS16QiBnMYCvcako=;
        b=AOaMDuhgPeTY3SME0JSJpjXDOaNdYANhHxWzd8Zi1gHklXy/aYPVnvtK0nQLiZTpjN
         E5oDUqPCZLquqNbgif21ioDzoegaRVs9gGCOfmYoc1DDXaLoFioX6YF98R0Q9Ad3Oj3F
         Ty7cik3P9BXVsZ8d3exzeCs4QYze7E776YgXzk3eLQv8CkMdiLCSH9O6ZkXnzpAFtG+n
         4zAIGpgg8Rs6DMljbv30/nAfILA5w9ffnGVcKk72ZjB+v39dOulmiKvImWoQgc8gTm60
         jnhYzLLiCJn4rFHiirrvnXQdYz2rYoITxb9QWfbm83bDYsFuZL5NIPJSJVGCQYs19Hrr
         uK0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356657; x=1797961457;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fm7Y6So17a98wgfQ7STFyzOFtKuGS16QiBnMYCvcako=;
        b=vRL8TB2SGr51pXPp6iku5h3eJwCYTndRqXpU8ROiN6aeU3G6qOQmDpipz+lmuxnyoH
         9mv5KnhQge+pQialw9MDhowvRnz3l1Gv0S73hsYqFfsVtV6By3WySUGTn18mHWnXODIv
         Q519aMwhWhlvlQaawsHm7M40boDgu4eBx+wPlDp65eytaj/bmhVvB6duZRCugOPjo+Uh
         57l3+N+iJiCejlSaVhdaRsk2UhTVcKr/Z1HKUtU4lhvvwoZVi1sp6gIkhDIts0fWSVpq
         MpeSbRUv76zDdd5BPoZyo3upUAmdAeQcKoeQlw/utOEw0s4pKJnnkJx6EzPYxj865YS/
         SxMw==
X-Forwarded-Encrypted: i=1; AL+hErGjRNcJRs9EseLNFN8bJ/V0krsdgcpNWvYGBYvgnxm6TuMP6oMGrn3zl/TwZsDW37OV/JxrroSBiU5XBQsRqlHV@lists.infradead.org
X-Gm-Message-State: AB4q+uHqrgMUdeiv32CRcHIawfVJWh4/qBAMovOrDnEmjIMuNCmcojih
	rJWVJAyMBDShHmsKUlKXjiBCLFi5Cco4AKXGji5T7aUdHhABxx1WGAG5
X-Gm-Gg: AZFdTZd8qsMsySsMSZ0Jpsobopuhm1h/6rS5jtuPvIT4xnhE4VLWd0IfLfvSrS/FkTZ
	kqaLtIb1OTFLz1KAEXIZmo6ICBs241mduzuPeglTgA3mIPhWujIemw+f/x9M4KIEigmNPXYNqeR
	9JzZoQ/WHV0wT5TsuzJh2VsRMEpCk15jRN43Q+64Py72TwVPteh5CMZnudECGVQT6gz5aVNbwsi
	zr+XB7TPUzZEEUevn2xR7lUfqrArTLbLz28TqVsewsgTPOelr5HE4gfq6ItCLHRWpnFTASpBdGS
	7a+xoin0pWZCSWJ+bgCOMaoSC/e+RfCb9tDvjNE3QdGcbEwv6AqD2QHRxdiesFRj9c1vFyq2yhR
	rv2Imfcx5oGAoUIL4FWG5Wmc4/8HRrFqoNymU1qEf2qTAtm2vRM9p50Es9Z1NaAH6Kk+UZGeYKl
	xzIijO99kAE1tfy5lDAFNF9kZk9bamiriJGdov33sR5WN4E3tISTUspZvFj87zrbRA28DBKCwYL
	DO7FEXD6xwTw80AgoSuvd9NZC0MiClkLswGcYUuBB/rcgyXUyhGsUTGqvwFdfE92H9YPSGnL6O4
	0UdFUDzYMKlfFZ9/J+8eKJ80GAMvMPm+tRvg/WyAVGC141KjOfRXJkUvx8DEa6HuvYJg5yxYRus
	YxTTpDEBgsw==
X-Received: by 2002:a05:6512:1cd:b0:5c5:1960:deb2 with SMTP id 2adb3069b0e04-5c51960e412mr2223409e87.49.1797356656417;
        Tue, 15 Dec 2026 09:44:16 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c6a3sm613790e87.54.2026.12.15.09.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:44:15 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
Date: Tue, 15 Dec 2026 19:44:12 +0200
Message-ID: <20261215174412.18296-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAMEGJJ1Eo5GRFG-y6U8_Q_eyOMJQN0fLd-Ux7ME_PY5x=aMYKA@mail.gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com> <20261214102017.132957-1-artemmartus2012@gmail.com> <20261214104358.138226-1-artemmartus2012@gmail.com> <CAMEGJJ1Eo5GRFG-y6U8_Q_eyOMJQN0fLd-Ux7ME_PY5x=aMYKA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_094419_411179_9DE52216 
X-CRM114-Status: GOOD (  10.39  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Phil,

On Tue, 15 Dec 2026 17:24:54 +0000, Phil Elwell wrote:
> Yes, "brcm,bcm2712" is the compatible string it looks for. It makes
> sense from both an semantic point of view - C0, C1 and D0 are all
> flavours of BCM2712 - and from a backwards compatibility stance.
> Otherwise, "os_check=0" is your friend.

Thanks, that explains it.

For mainline, the D0 binding dropped the "brcm,bcm2712" fallback in
August, because the D0 isn't compatible with the C1 at the DT level
[1]. I'll follow that for the CM5, and the cover letter will say that
the stock firmware needs os_check=0 for its dtb, with a link to your
answer.

[1] https://lore.kernel.org/r/20260810-versatile-hissing-koel-7fd6e8@quoll

Best regards,
Artem

