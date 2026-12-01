Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BDB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 03:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dz7gzbmT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOlajMDC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=skyPv72lq4ho2Q8Twt+MVWpVzpTQdpsfNccAd2Riqxo=; b=dz7gzbmTNPAjUm
	1f1McN2VrRYjUO8DiGhXfunBEnAVJIi6VEXM5+6pmuJYKDE9Me4Rx4cDC5ozEOvUHIoFnklFaor4f
	1SNBs7jZtPxNS0Nc0WEwsUZmMbsjlLqDc4Ukpe2WdEFT3yxm23Bq9Gig0ND5tYF91j0d2Dxejf3HI
	O1mLbItelmmYjjAea8DrXhX+fkrVKIwLTVI9Doa5jOqV08w1LgjoCKpS1wIfxv16xWq7ILaYVvdcY
	LwJSY4n6FjnGRWIhxu4ZwgpXLRETLEe8rEr+PiCa5RRfCYqQPUAJbg0FUMnl/uPl2/cz8jDYVciiu
	E/MxOR4Z8gDwihh7eYGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEaU-00000006STh-1ZG7;
	Tue, 01 Dec 2026 03:31:26 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEaR-00000006ST2-3PbR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 03:31:25 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8b6b22be970so4211110b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 19:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796095883; x=1796700683; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skyPv72lq4ho2Q8Twt+MVWpVzpTQdpsfNccAd2Riqxo=;
        b=OOlajMDC1qGRqXbdhggC2YAGNoczK0csQ879RodxLsMASckwo9iZVvVIvoV08ZGMIk
         cNtDjRsii7G7bZ6O9xWNiDzWip9p7jrie0hPl1sqRKVVuJzj5VO2Sw3ljmnF82rQw2ll
         3o8xeYcY9tl/uWo+ka7u711BiAe9RgxUmfUZzXOXvWQ5LU980dj3EfxKHlIwmvA3KmSw
         Axy5Qm+zyRK0s47w6h3NRhOpThGuSeK8fHoFkjsjrunTJxMzMZJdzPISbYimtc7lYu3Q
         mmP7fFlMyxPlQBJ2a4TwKsMq9OBstCYFr1IHzWjhfEtWBKKW7+sECSVLwDq2RYn9SHu3
         vXGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095883; x=1796700683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skyPv72lq4ho2Q8Twt+MVWpVzpTQdpsfNccAd2Riqxo=;
        b=e3W/hjRVCifSRXdI02+kynigH1PvQn5VBN2QHIpmGj/YhjTs104LUbSMwi3xsk1rhD
         737x+u3qESHEIPNY4Q6gHCrZZZZD07+gTKlgojNnIVk50fKgUZwAe4LlmPMU/YtcQ2Q+
         3Fd/jsBLxyby7PNyfRra2XD1rVE7TvjlibiJiEq/ndcEZ0+NULJgRXjx7x+iPv7Pj2dS
         jpS0vfu2YzPmZVfto9b+ySq/MGlalydsAjTXMcVNV9KZ7FIh+fLlX9TStoF5LDXigx6A
         2/3WNMTnlzjj6bjOPNa5tW/0GzfBML+U+0g5nBlrKMlUuwmg0OY3sTaMFTPAStBjfJCW
         WyoQ==
X-Forwarded-Encrypted: i=1; AL+hErGC9D8XNmbvOvsAs13Zh5NLBRzAEfoxubWieg5L0Pl2BtCWNthxu9hzboXeB1foPt2BgUtPhPHCFGL+U6GArhb7@lists.infradead.org
X-Gm-Message-State: APuU4Z/0gMZWITdnt5hBTPlArn9k1iEi0TYt4DNcvddOcACFv2WETNRN
	zQRCxq1ecVSj/0alS0h6ZDoAKIDikCgccNrt8jQiowp+MlhO4l7A4Cbo
X-Gm-Gg: AZFdTZcKYij6DD2mFZ7OKMzlnjnu1QmsN4P3Iz3owQrjXFhGMKrIz3Pk75Huzl2w5iC
	AovunYU+HfwzyDa9HMmuqML32zGqB7RKyNDD/u33yCZUcb4fo7xKasU3R06CFYek7vgfxOqriW3
	7ya1vk+oLyb3ZvAdXLU9Hxbn6OoFJ1ZURLVnv0iyAvDksuEEt98GKMgy89fGezKw70V2H3kqFE9
	K74XqC5lHF6Up1Nhf/xW8RXIdY6YnMrHyjMtZt7D3610biMaS5IdeJPBIPYDIlHVsazHf8eCW/Z
	V4OUsIdoseRTmB8E5VLRyx+GLbcgv+/JkmITnuDpKZ3xYgBOCq+RBB9PsZ7GbbvPzT0jsB97l8z
	nYnn/AoSqQxwOe8spVb9ggZEG+5ppNyVUzy4ahdbVslDtEfmadfvzcmmnCcgc0A3BT6jqoNVrVi
	46o7WF0YaFspfnyIFxDoO8nJJovBEd0XH1Gu28nOe30V313SGtqZ1JsMYB1nTk2X0cAHtC70swk
	0/ilqSNxJYviONCY1zI3vmLKuBi0ELqxReE8T+KmgDs1+zW+j6n0ib3cZf0qLKIYdbstxOoYMsa
	+CuyM+BCkXmTyGtUFtq9PAK1kAl3QuLzuA==
X-Received: by 2002:a05:6300:614a:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-4014cb3ef9cmr38897832637.24.1796095882785;
        Mon, 30 Nov 2026 19:31:22 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c29sm18800117a12.1.2026.11.30.19.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:31:22 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: james.clark@linaro.org
Cc: leeonion.muyu@gmail.com,
	leo.yan@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	robh@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] perf: arm_spe: Validate the data source filter per-bit
Date: Tue,  1 Dec 2026 11:31:16 +0800
Message-Id: <20261201033116.2453769-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <"3dffa952-9430-4947-b2b9-9a826f1cc938@linaro.org">
References: <"3dffa952-9430-4947-b2b9-9a826f1cc938@linaro.org">
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_193123_857213_8D4B6C7D 
X-CRM114-Status: UNSURE (   6.06  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: leeonion.muyu@gmail.com

Hi James,

I agree with your analysis and suggestion. I'll withdraw this patch as well.

Thanks,
Ping

