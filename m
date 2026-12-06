Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F90606A335
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 19:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IC7QMMMP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcSV9WEu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/VaOFDZIGstFzgnVErvptkR0FrK0eCgjWxswOs59PUs=; b=IC7QMMMPzg8HRQ
	O4aW4/cskzUB5KiDd1r7kMfNherWuvVDhBJVubf0+MGJ6ofLfsE+Oi36DbsIKlg+nMz5vO7H2jUxA
	HyD7kgZj9odBu4IK4TkJxGgCgu4dr1DItZrC8mo8fs8qcmgEJ0iwK6dtAcFsqj4k3klkviAj49HuX
	LrgHhxx7B7NF5FSlsq+K6AQggzhhaGGIsMx9yTwfLNT2ojMLkCVEUafUHUOLyEN8PrMQerByfs9OQ
	QPEBKsXqPN5zYqOZXQg/mLvLBCcXxhR/mv3wfsc4unPCpqjr70VH8UssINrAtfbGlNe96Un90un/n
	25EQ7oO57N4zQub+I9vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHy6-00000003zpu-46NH;
	Sun, 06 Dec 2026 19:32:18 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHy5-00000003zoZ-1CAq
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 19:32:18 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so2212037f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 11:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585535; x=1797190335; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/VaOFDZIGstFzgnVErvptkR0FrK0eCgjWxswOs59PUs=;
        b=VcSV9WEuBrQjb0Q35tacvBvQxwd+k03Ub5XpRxpmWMMf7xRZJFjfa+Ljr/o4k6sTF8
         D4uyHKDPnEl3SRPzAWIeLut2BS7YaApeo8cEu0xgQo8857kb68ZUQEc8LyD7DCKDcS6S
         Y2/U4B922JgsqusZV/fTHMvwngElSiAbUDLlkMwqC0yOZnqEUguJOAtKf1W23Z+26LIT
         oLUxAl1U3eut0ylfl4X8mEW/ImJPA7dvoKgjE3FnlB9ygsE5lOGkvfIXm5OTyw/SG9Tm
         m1UwZheyXk5C6Pv85p1bxU+MDJqULsVq1eeCl5V3tiOOsAyOCfmUtu4SlUgTCHsaSzVo
         wwmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585535; x=1797190335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/VaOFDZIGstFzgnVErvptkR0FrK0eCgjWxswOs59PUs=;
        b=RohzG1C3VZGuU6rl6X3ZC68QDQJVLPwBcmngmo30VJWqb1TCfYtKKVGRdxVwPGfS1S
         uYQMJojGU5VC8Gu3BA5Il6PRpSh3IwGOavdoKCU4HWZoJj4OjZff7KL0hMKMuWXFC3WU
         ibMTIGbsff0nUUOo1DVi+pEXRGdo1Tw/lvC6AHC2p5kzkUcxEHYEifQF7e2+8/0qPdjj
         O811+G1sIlL2OUXQHu5P/dDXBQRi31cbEQ4s62NHwO/ishjHDLuAwZ+CucazPRtKvnW5
         PN75ZdJARFCc68X/E9MHD9fhxOl3PzWtxpcB7tSjCu2s2qphdnrHN9YMtuHK8M1NH3Pa
         bodw==
X-Forwarded-Encrypted: i=1; AL+hErGoyKfJKcyEglDF/MJnr2E9E0wDUlCHElDgROwMZRdtC+vz8t54LKrYvXD2zA4iyWnqRmEQNpiznt1FtVvXJmpa@lists.infradead.org
X-Gm-Message-State: AB4q+uG+lJPV639Z/CVKjM9JtMFSIiIFwmNlzFOogOhjszFWM+vr6STZ
	mD+lMSWWRx+ROPI/AsfxJsHEzVk6rpmFo+EHKba9MWcU8E4EH3kh5joQ
X-Gm-Gg: AZFdTZciGmw1pmhAAZNojIPz89RWYb95s2oibReUrnu9aBPIPbeQuXgSUU/TS/3sS/b
	CxEsCojiSm3aYeqITmI9sXVt7YsxIj3f+wXfbzCCnMdLSybL/5VnhNiFWgravsJG6x6KtXI5YTG
	Vmj9SMiTnY4rcvB/N50t363oXYUh9hvaYRqeyAm/KXbN7UJNDAixNKXOLgW9uR7po1UREos/V6V
	DKquzvs5ZLhRFVWrGY4k88GIP5Rn6nrOKvQclCgwctMX21f873f1puu1f9ryt/Jh9tKjeq8WWp7
	dN6mPw8pkZo827RdRF+Oj8zW130ljEViBU2U0HbD5USs3lP3fEMVKYr33OjHAsPNOTRyQlm3YzJ
	gv4twg+VJ2QmbCw/A/9y4DzsKU7FoBNUssxzHjbDPdCGFMR4RnLoOgrX83gS6bjJcjesidYOdt2
	rDpKVU7QbghUgtvApd3zsr5dDKFQI73uKsKvZnEwqwPB4cQ4umUnNDyD7bcujJxD5CWH2bQAq+h
	ou1IBTodVQlk3Jrcd8eI9VljPqHT5zkSNmOMwHcV1lCNXt7BD0Pvc5R5BF4z6adRRel17Dlc+Vs
	My3J2rLIac8J967HGSnqoZz8fQ==
X-Received: by 2002:a05:6000:2085:b0:4ae:e824:1fa8 with SMTP id ffacd0b85a97d-4d1e8db7b23mr17800358f8f.9.1796585535132;
        Sun, 06 Dec 2026 11:32:15 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f3635csm18763048f8f.26.2026.12.06.11.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:32:14 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Marc Zyngier <maz@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] ARM: bcm: Send the BCMBCA CFE wakeup SGI directly
Date: Sun,  6 Dec 2026 20:32:09 +0100
Message-ID: <20261206193213.136226-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org>
References: <20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_113217_334119_EA56CD93 
X-CRM114-Status: UNSURE (   7.59  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 22:23, Linus Walleij <linusw@kernel.org> wrote:
> The GICv2 driver learns a CPU's target bit when that CPU starts.
> Before then, its provisional target mask can address multiple CPU
> interfaces. CFE wakes the secondary when an interrupt arrives, so

Tested on ASUS RT-AX56U (BCM6755, 4 cores), all secondary CPUs come up.

Tested-by: Wadim Mueller <wafgo01@gmail.com>

