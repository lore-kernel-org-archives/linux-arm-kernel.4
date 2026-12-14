Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26027606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FoujB3Hj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gm4DFyD7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2YWNMSIisU6VqHQXYGeH+peVHcsTinhl2ze8QDKIRWw=; b=FoujB3Hj8qMFVD
	mtsw5UsJE3WtpQURtST4YhBubBf0q59nVqn8t6KQ/yj4TEJAnZ8Ee5TX+qDiPIXY+QjaFweJwEdMD
	oAVVYgEPLzxOkPsUkU+JdFq5AlWxiljT8TD96KCvaWX9BRXfwMxzPK1bt0niJQIwwMEv1XS5UX4oH
	2xTZ8yWYvbJRIvmIpzo9WBCdEIWNQ47ff/QLEE0bWRV3+0hPpazfAGjKu4i9PHdovySxAnhdkzwud
	O69I6mYBc9GpoB6EG5HHQDwn1pE59vIYc2vwj6JLAgFKtXQSiTKDbUayOBAcSMT1bywjUNAVCeWF2
	YwFI1gWtp/A4PIRc3fyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0lw-00000006Xbq-3MpB;
	Mon, 14 Dec 2026 07:47:00 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0lu-00000006Xar-0Qfr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:46:59 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1604206f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234416; x=1797839216; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YWNMSIisU6VqHQXYGeH+peVHcsTinhl2ze8QDKIRWw=;
        b=gm4DFyD7/WTS9cxCyICczX09NsNgqipVR9qEijkzgEuztrt4VZQKIzWmyZD+oK96zp
         mTmcMAyqgPxuhWTzIg3wR88fsh1igUT23BVjDMQ3dyqrO6M9RuOAmQUQdOuHhzFMeuoV
         RZLGWhRA2hJT3hwayCzK7P8C6wessEmpAGihkWn6OpXCKz4CSFn+mBIWjCdZu7hZ3NUi
         +7iW0euWjGdL7b22SmYYQuaHwtxrOWa6TtgOKm4jdVerXu/RJztpgxTAjDUAJLIxJmOi
         9bihRSj7ONnRsBsKIudGNxXuk7mICNPkFUqh5k5eduv8bdAzAH8URYrA4c8PL+g/5T9t
         +bVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234416; x=1797839216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YWNMSIisU6VqHQXYGeH+peVHcsTinhl2ze8QDKIRWw=;
        b=H7LagKJAsBtBlYs4nNDR2n8bN5mHvjEE2e+mAGhFn5gXVsTQoF6SHmCM0Fv0zvc1QC
         gznOwHYx8w86g2swSz2yWhuco9ArnwgFoJ6bo+DwfOGCJKrdPeNd2xykq4OyChjUpb5+
         dUstN4RQ2cadKxd8vUy8wrmjg17tZy+5HdirWSQtywwFni79eC45AdrwKm8aH1u48Gi2
         ZVd97i39IHwJgOOU1LcwtMS/L/LKZ1ukmSBZLYN9Lvz7RpoKu8Lwv9LR/TDRXLpJxnld
         BlJm9FLZsmX5Cvv2VopR08qBMQnRFSKSRPmKbToblCrOxTdS4V3JXhXIVOpQ82o1X7dw
         F60g==
X-Gm-Message-State: AB4q+uHFryKIKvTjRkB5CfeWVciMxXTL+bw6zPt/uTYi+7Kis06ANh7x
	mSfzpqInFOdA1CXu3y7TUJPiDYS2tQMJEKFmNtT8kw51FL76eIumY063
X-Gm-Gg: AZFdTZfjffCyDWwYiYjg7/1InHsfENdL8RljdgKR8DIzUISXp37BTDZi/ZjWF1ikpMl
	9dyLeq4R3gynrSU9TlNEKUDNOxm1bXhy06+R56+GFGV0897PtIdvfAvKS182KOO1uuKwzUqVtwD
	10pSBwo8nlwsHH5LFbwNTMERV6+Kxle3SP97W2brSOXpI5R7/3QW/iNX7iE5DAB0Imel2cPCFxu
	XV6/59RKhUG0jGdvNaFGJbmoTb8Kk7GzpCvcKZ/KHk8XcwT0tUnyXSacSYq+UiAXhbnNf6gb2om
	eJwyzD7u44ysAEBYPo62tYaahNrNe8LFt4oOVPstQ8gupIE3W9GsmHlmGW4n3Uf3UgUVfQX0uzD
	tTp+fJAewQFDUwrSNNcCCl19dxZR86BTez1CmMb2y13XkZM6UNfIRuDAN0OyOqZHdDHrq0s4z7X
	tTZs8JbYBiTSyLnW4XHgp3GsUpxJHUHwtmNE1tSWT47c39SiOrW4B3fBufoCf694Egjgt0gG7UU
	G3sExfsrMOJPA2h0pvYYk98bW59qDk7VHXMV++7cN2CrRiDf+7KDC3bBaooerkE+PIHztLmWTEf
	2w+g5vkze9k9p74XL+2YpbCTzv2cNBJU2In8A47eGXVLsNJ67GFOx3qahDJS9JM5j7cx4tAmhB/
	Hghmt0iUUWl+b0ZdQkUfwnkFgxLLtQGgGVzYeWjtK565M9PhcIxRdM22UEWrhytfEJqFCwd8pHl
	kpc8FK/O7hXqvIH9qh
X-Received: by 2002:a05:6000:2995:20b0:4b2:1d92:211b with SMTP id ffacd0b85a97d-4e4b56192c9mr9157256f8f.17.1797234415594;
        Sun, 13 Dec 2026 23:46:55 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm8417955f8f.27.2026.12.13.23.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:46:55 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Mon, 14 Dec 2026 07:46:54 +0000
Message-ID: <20261214074654.1277033-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <P2sItgLkRqGZa4OOeZAnJw@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <20261014072109.1759502-5-ghahramani.navid@gmail.com> <P2sItgLkRqGZa4OOeZAnJw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234658_155524_136D639A 
X-CRM114-Status: UNSURE (   8.62  )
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

Hi Stefan,

I tested the LSP0 timer2 resets on the H3600 with the v7.4-rc1
console-only RAM image. Timer2 is not used, and its control and load
registers read 0 and 0xffffffff. I wrote 0x22 and 0x12345678 into them
as markers, so a reset would show.

Clearing bit 3 at LSP0 offset 0x0c reset the register side: control
went back to 0 and load to 0xffffffff. Then I started the timer and
cleared bit 4. Control, load and enable kept their values, but the
counter went to 0xffffffff and stayed there until bit 4 was set again.

For comparison, clearing the timer work-clock gate, bit 1, froze the
current count and resumed from that count when re-enabled. It did not
reset it to 0xffffffff. So bits 3 and 4 look like two resets, one for
the registers and one for the counter, and not like two more clock
gates. All changed words were restored after the experiment.

I am still looking at the other unnamed LSP bits and will not give them
names until I know what they do. Once I know which reset bits belong to
which device, the lsp0crpm and lsp1crpm bindings get #reset-cells and
the reset IDs.

Best regards,
Navid

