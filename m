Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F105606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hhw1lRgG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDY40ojI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GYxmjV+myIBcPGswCOIzpRMaTCtdL8Ihijwnth6WCHU=; b=Hhw1lRgGcrMpY6
	pwEgcARUKbEPDjhRUfqveRNGdWEw/Rycl1cyPt+RdDKyw8666oIBHNbmlUV6b6kWY9zEyi/Q7NhzR
	I1E8gCXjqwTIAlkuvAY8LVgRbKvyBbGt9DR9yvHLysAHes3XC7dwR+a7D11AxP5g7ogQiCLLz0iiX
	xm8Ek/kbKeTlNmnP3B+lOmJdHHZQg1G/aBxDWHMg2SdW2ccqe8YSDDjRtW/Ta+XOIyrVt+6Fphc1z
	aVxyUfnTK95TBUq8g1GJ0jCTrQgDv3qafXwuvAfdFCJOsFgyiT7ZF3lNiBzLNF5E7fVye7+nO1Awa
	ckVbbWxuhAvJSVQ4S4iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchZ5-00000004fov-22Tb;
	Sun, 13 Dec 2026 11:16:27 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchZ1-00000004foE-3H9k
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:16:25 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b413997581so1314577a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797160583; x=1797765383; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GYxmjV+myIBcPGswCOIzpRMaTCtdL8Ihijwnth6WCHU=;
        b=FDY40ojIPB9ld5E+UC9co9EBfNJrBrlRat5f5ilCCG1FBrFpMQNL8VOGa4bzU4BfFO
         lr86TDoDl3hn4MSF8Lq/j7dqehaHoGljtZLhg/qIc/W1OVl+FoizC2WXliGkyP+9kV3X
         zQbdvGqstvlXr/p4G8WlW3fgrZVz1zHb4YhiDoNiEHhNcSXHR/Ai+Stim8k3CVbh/HyM
         DxVaxnF6RL11CqYFrICXOcA3Y9yySK248nKArmt+pemSYpVlt52E3lM0ZU8fLZcwtU58
         XbgcIlxPZmv/vVs9UnDX05EoouaM7vIJeKl5cIbF+uz5OaIExCw0ngT5ZiXnHNaYhIiI
         18RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797160583; x=1797765383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GYxmjV+myIBcPGswCOIzpRMaTCtdL8Ihijwnth6WCHU=;
        b=shYjbTeddlYHkT2KWQJfkIJG21e3qTVIJ/UfkJ7vi/vPVr0uAnooyeMNDBVaG/rer1
         NoH2f4UJLllw4R7wQkne19FiOiOhI04kLrn3UizZMqrfTOW0UoFpPJXS6Tl4OLNfIDyC
         7KXM8DbYcSPjHCwFrUEtfAWpZF0xyojY7/J6WKZIxvDh85hieh9sNfueRQ05Gy3nmsq6
         pwBayDlTGujn0wdiJsAbQX6S/OF73Ntwl6wAEXxAIrAh/fcJuPVupMx1M8fQSdj0yD4/
         EXSbaZCUb6ll056yX1P/Zyz4hccPtrzrqLdewe+65M85a0HeryvSlbfNTYHrtSN6efAo
         qOTA==
X-Forwarded-Encrypted: i=1; AL+hErHRNmMiXIOzDf3vh4Pi4s1N5r1rDaU866C/xZLd1P7JIvI+SWx21jTFXabHmtFvOYPfqSrsv9KcUMAX6fuNyKOR@lists.infradead.org
X-Gm-Message-State: AB4q+uFMG/uhaKOvw5VcJbh9uA2e/n11in5+za8kdOkEyr5xrMW9CgeL
	XHdt4S2o/fH+j9o4JyX86r0HtoNV3N9PVkfAVt1onaxtmz9vqo3E9rBx
X-Gm-Gg: AZFdTZfviShGBE5qMKHWLuSkc3Zpfo5uHRJ40sOSQ40O1fXRB2twKtWd+3K/48/2TpE
	QMYobIu7PNdjyn8ig4ZHRdwuMZevFgH48ESxaT+/H4cWA5myehvHoDwpjV8QJpVZvFt4jXHxgSc
	W2Ip6eXJPZFuXxfS9HqhaPU3ZoxO4XLlZDmnu67Qn+OnT9Akh0w1DkKB4glBlcVTLJYH2WC5WEp
	x+SfK+5olWZ+VldWbXwe5BnmuVwqSfeENNFvrYMQygzGEGRIdDlVwmQ/cSoqWKzriTI3qgxYBK8
	oGFq5PObif1xYds4o5xWbAvqALaW2niUddm0NuMFG4ujCm8CipKxK0An4PrKFcQHOAqb/WNN++d
	CVlJm6RSoWNAIpnakn1DBXuvWb0oaUCTOltFz+kfU8i7ZejdJ3BagNhntK8LmgGMojk92Vb7mGX
	zlD8tpCaCDeeYioGBv0a8rRhir3sfiJ95U4V8evDZ69X4W0jp2MFIcTrLRv+APCslYlds/1v117
	zSBuA6g4/NQj11wCEgzpAn7o1cbb5ZARgTY5ms3HeSyIVtVrOpxYwFgVteLVputnZqGxF+WlfeH
	nJyhSvnl7cN6NHh6pnk1pslWi5+rx/UEcT/a/3CN5jdDZhEqHx64888tVqRet9uvE4vL029lr7w
	E1CfInOfXr3vn1yO6/I+94YkMkr8V6g==
X-Received: by 2002:a17:90b:3911:b0:3b3:a74d:f848 with SMTP id 98e67ed59e1d1-3b8e05e0b4amr2824143a91.15.1797160582910;
        Sun, 13 Dec 2026 03:16:22 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-52-220-120-208.ap-southeast-1.compute.amazonaws.com. [52.220.120.208])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b910d6c7sm6276143a91.0.2026.12.13.03.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:16:22 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
Date: Sun, 13 Dec 2026 19:16:11 +0800
Message-ID: <20261213111611.209378-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com> <20261209081634.ZQ9pFasM@linutronix.de> <20261209161130.Qz2Vnt0p@linutronix.de> <20261210070207.367475-1-shanshanzhang711@gmail.com> <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_031623_849859_9B49C7A3 
X-CRM114-Status: UNSURE (   9.23  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Martin,

Sorry, you are right.  The wording was misleading: .use_raw_spinlock was
not present before this series, so v2 added it rather than kept it.

Sebastian had noted while reviewing the split-handler version that this
could be merged into the threaded handler and that "having the use_raw
thingy" was "not hurtful".  That is why v2 retained the raw regmap lock
while making the IRQ-model change.

With a NULL primary handler, however, all IRQ handling now runs in the
threaded handler and may sleep.  As you said, the raw regmap lock has no
remaining value here.  I will drop .use_raw_spinlock in v3 and update the
commit message and changelog accordingly.

Thanks for catching this.

Best regards,
ShanShanZhang

