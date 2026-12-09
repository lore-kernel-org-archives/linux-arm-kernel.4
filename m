Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5A7606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 02:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bmpO20ve;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDzZD/dv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DvT3rir7z9r+9v4/zaOX4uduBmAyfOvLA4E8TYGDqYo=; b=bmpO20veS6Ic+u
	qr1J+JAygAHXmn2x2oKkRhqJyRCS3GmAmtK8mA4T/7yeI8QG2fexZ5neYH5EGglI3zRfH8YzQDmKT
	geR0tVfrvFMfcQPdSRznSmNvIUy0DDv9QHo8O/TgCksTvAVS/PVFyNotV063f/1MHihF9Yz3PUn6y
	ZEubl3DQs0xGMh/aXFmmro9958rjfhSmRzKXy3U33ijElqmjWFUZlCeqxCCpyi449jAxaOOm0kzCQ
	PvCghVJvuq+dGDLWuBMGs7B/KhoJESWNLV35LQFPdOwTRS51nWEhNm5TRJYNwpWntk8GxEd8Grnsx
	g6Q0TLFHy4bPfF2sKBig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7fu-0000000Akat-44IY;
	Wed, 09 Dec 2026 02:44:58 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7ft-0000000Akaa-09ft
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 02:44:58 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8e2e3488d66so245596b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 18:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784296; x=1797389096; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DvT3rir7z9r+9v4/zaOX4uduBmAyfOvLA4E8TYGDqYo=;
        b=xDzZD/dv1f42x4BIpU9Bqtc6fR9sbBWyiLtcWlBxcTAqzz/QHvtLf5YafESrFeretB
         5ZFRKhtx31eA4/05n1FFvySQQI3N6G6LdHVQSqlUSRcJ+7NrDrXV44erhGdIs048Qwmu
         u6faRXuNmMdGWo/iFEEQm0rG/dqZCHh8cceymi+zQJrepI52erhPRM8T9WWH3lPBntV9
         RfJGuePJ9/9yG4TivShIJVZBVDHzOQwlF2qp+dMnjwvpYvOZdaWtLyiL2KQVvqWS8qaH
         cUp6d8TSbxm/FROG+3j+nwAA1LFhZe8q+PFB46R4SSBIWI+6dzoRoJncwK4mwf/c0K5K
         HsIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784296; x=1797389096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DvT3rir7z9r+9v4/zaOX4uduBmAyfOvLA4E8TYGDqYo=;
        b=nr8OFlLa3x1zhKM5GSuVwf+kBGtCmEGXmDi7HufX6g4PCJs+223Qa2qMflqdSLVi2r
         CoUx2ksuTodsfU9U5hieUjU1EC2r/tja60STDQlvVpVwUacYNQisoqym3MrO9Ff+VfOL
         e3DqCsqFILVbJbMSjwYg1rWng+EQcscCxClOiH8CPHdSlughhPKtzGlrtUIsUsmZq037
         wlhc/RS8TAII7d9DgpxLa1pOT5hi4SKXxkqZ+EVKLM5OYJ0e27wF1lgBjEhLzD60JOAZ
         S8gGFt8pr3tfTw+aucil5/B40CyuAppq+VRwYwqZfYflFfXqHg0PKXtH5r0050WtMPT2
         gkTg==
X-Forwarded-Encrypted: i=1; AL+hErEsS/VKS8HmR/tDg3jjPQ7OUDHRnzlu26AJoVJG0TlwrjcU0o/h9Nhtz08HivJB3+RfLZkEcgxnwtpyw0l/BWxE@lists.infradead.org
X-Gm-Message-State: AB4q+uH/0oXhwfIeI/lDqrCp03Ct23Fkgmqy1Cs9ymcgAkmDPerS39lZ
	225yCJreNRlaCWiWQnduXOG6AP+LqVfIRQKDIQXb5SfZ2aDTspNYg2KH
X-Gm-Gg: AZFdTZeVt1tRuCFZPvonEk9uoyoYEGesfDqc+Iokqb1DLzoAtXbzousNc3agXfQzodK
	AhFVx5Z6vuOgxJavwWhLLXvLhNChv1NFMzD9Oaoei2t5ET5qf6cUM3I7uQRHIiFzx/josuFA9ej
	l3lJMWNBuuNKQWyv5PoICTCLeFtL9QuarhD7woSMEV8FRaisdNBIS0btCrsAhxQVQ9/lXsULbSw
	DS/7Q8T2wd6xP00MGXvQJrK7wgiOorCj4PE1dTIraFLWSaGWzRZW95ccBja9uBcx0Q+K6xzveJO
	8g2XjubYgcEN4eJb9CRHfzVr+39sEebncG8kBa/uO3zt+K+zaKcp/qaQwewNUzQbPEeRzMuzJwi
	uQSWG0f7nlFbEeUCkhnC1TKvamtsMkeEbk4iMfAV759jB2G+mpuTgQM00aSod9SdRa6Gc7i62gY
	ZIIxEnMZ+d+EL2oiAhBgfmFSaYMhwHkizOzM0TPORjLx1FXD/H4lw9Dh6xbo+ASoIoLnWVwjiiJ
	Qc/eHgOfFXKNsXfRklsgE6B3RWF7Xs+T8K2bZREvvsTTzkq9P0nI1tMzEkJ7512ffhRrtT92j0i
	2Fq+i2dpgD+ZE+pkSltGApZxfghHI1vJQeZrKi8GgIoEt7v6DpfTlWOmDZLFQcrtSAnbYA==
X-Received: by 2002:a17:90b:384c:b0:3b5:7782:10fe with SMTP id 98e67ed59e1d1-3b86f7471e7mr1711782a91.48.1796784296092;
        Tue, 08 Dec 2026 18:44:56 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm6587690a91.11.2026.12.08.18.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:44:55 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Borislav Petkov <bp@alien8.de>,
	"Luck, Tony" <tony.luck@intel.com>,
	Stefan Schaeckeler <sschaeck@cisco.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Date: Wed,  9 Dec 2026 10:44:16 +0800
Message-ID: <20261209024416.1551970-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <TYZPR06MB7920E0F8FBC963EE914CD211F2562@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com> <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com> <20261207005355.2257138-1-ericyunlinchiang@gmail.com> <20261207011509.GDaxYInVKeePRqcpkU@fat_crate.local> <TYZPR06MB7920E0F8FBC963EE914CD211F2562@TYZPR06MB7920.apcprd06.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_184457_076549_E6CBC037 
X-CRM114-Status: UNSURE (   6.12  )
X-CRM114-Notice: Please train this message.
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

Understood, I'll drop this patch. On a board without ECC the message
does what it is there for.

Eric Yun Lin Chiang

