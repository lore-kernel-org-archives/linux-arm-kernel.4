Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577E4606A696
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 01:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jb6lu6fO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbdFHOZc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YZwENhe0YUh6yV4A0itN5CEvaXZ4Qcw6mCtbIDYAt6s=; b=jb6lu6fOudCkjl
	K4Jb/4+5YH6XWZsrosU9bwRey6+Qm4StrfKS93Z1w7oenE8OWXieo+a8EjCr0ypr/0PwpN5nofxRH
	U5Q+MqQ6F/c5TzeJ9wKKayPhi1A2NhKalKOqMY+DtJAfGuY+9Wn3y/gaxhmoOmD3hWtw55srsaC/f
	h8/C6AuFDGxjEZM68Axw9N1tBoUFYkybcUvO1CeItnqNkE4E+n9vqtEmW99ePpDwIKzU1FAhSeBEr
	6ivYqauO5JhMClkxXInD3FGyGmh0vYSVAIvtFwhptcORywZLUk8w7y7H8gd3MY6GzgCO+yk8qp712
	YtXt3IKXzQuyVL0qls3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNEs-00000000zKC-44Q1;
	Fri, 18 Dec 2026 01:58:31 +0000
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNEp-00000000zIi-0gCB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 01:58:29 +0000
Received: by mail-qk1-x72b.google.com with SMTP id af79cd13be357-94b067cc4bdso189999485a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559106; x=1798163906; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZwENhe0YUh6yV4A0itN5CEvaXZ4Qcw6mCtbIDYAt6s=;
        b=WbdFHOZcfWTMQOCe+oIl4zhs5Amj+inmVPOXZ+6M2UzQizGxTAeF2mrmQ6tjKIbToJ
         v+AnDkLe4S7AZDred149/FJrWmibbs4nYY/nQ7OTY5oTxsBc6qZHkEZl2PNJj8HMnYDP
         BqbEhZtt4Z+z7GvvWNnpN3vTlahAa3oaIVB+VCVT7nFn6QX8W1D2d0Gn680XTiKi6KO7
         9Y3M14FpEbbbzCB5oI/Q3z3MMfQAOt+obQ4bK6823u7Mg8kUmQOfKTkL31AbDnsQ3vJ6
         wASrl6t4mcB7be1CXelOUMc8FAeaQBJgcqXwdb9daIjDD9IQQVjlb5CLJRueN+jBRKge
         JZ1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559106; x=1798163906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YZwENhe0YUh6yV4A0itN5CEvaXZ4Qcw6mCtbIDYAt6s=;
        b=HW77YLmYJxF/FMsl/OIIhXljTkVmiSUc+5rfBgak+zq1j1t6g9awQToyz3b6aewGqI
         zQ8BVCoAlF5sR8uHCuBKpPU+6/eb5c3iVkG33vwCFSr3OEM3N5ydHdVpplZGCk2jMifQ
         DyQXZuyIioQH25ZvGamRc/YQ3niEOgSZeUC1S7kNeo86toJdz++T9AFDvE3jWD0phDa2
         Q2Xli/w+wZv7ydhCa6sdI0HT3VaxuJZyTioexT8kzUYz6+bR+9nTS7oSdyjg5ph0V2+0
         c427Va6aXd6CCgLQ6VUxZgyWDUQXqEdn5JIeWSzgr62mTDPhUVtXs4tywreHXsa4wRaL
         g2KA==
X-Forwarded-Encrypted: i=1; AL+hErFddStzqV7KHAgt6KzRwalY6LUV3+qTqyCsUslXc7TBq+2R3NOVM4iB9naudre1whSoO9rER4dG2CDtg6qX2wok@lists.infradead.org
X-Gm-Message-State: AB4q+uHsaYyidwQeWJAx2cAyC6fX8Vvrl1OKUUdIAv+siWBzxDznYlOQ
	8I4QQ9ihYBe/wrm5iKFlL5NbITHp9rrHuDBkn5UtZsR9zULQLc8IZdz7
X-Gm-Gg: AZFdTZejQH21p5HYierzna+oKCWqSawQTE4ldD8MgDiw8mFAS196erpaIgv2xG/Zq7W
	DMIk1KjuIqLocJ622fMA3FgQ++KeUw9tRDMSdgAtLlz+eJB6hbYPQ/iLW7NnFGQk0bTZ74gt74/
	Oy1UHN76R4KmyHkHCGkeQ0FCK2dYuv0iNaaJMZ0dk2IivTBWw0N4CITZ5DQuel25IY7i+fJL7SJ
	9uajfn/wLxr32N0rilvmo/T8aKOGEkkdrwn+Qd8zEES2zuU8h5aPeRzlA/2mzailC5KlEwWmbUy
	P/4c17/rVnVbK5tPPCJfrD9TVGZuSNBinnxfnSl9OfL53eLFbwWfqm4x1pnC0Qyua/Cyg/F/zNF
	ueC36D7t3Qpnk/qE0OY8WZZQYx43s2ZyfhUPRLiFKIhRJ6kfbxn8CCawlKSDRn1xglTUJkTFEl6
	ChTqSgPw0Y9v6TW6D2SCjmi+xuIsPxXcXcqeI3IQKOt8yrzj0w/ym+vjEJ//UY8d9gitdN4V+VM
	aKXGl1Kc2jIkwcQFhEtSdKaPZlYqZd0+PHXfAyUh412CESiivxGHzVh8gDdXthD1mEY7PcS5Y67
	NliLsIKrFQmew3aLhmWzw7QB7twvQP5gD5q07sj+zfeCaFiCR1JSSqCaJTSa
X-Received: by 2002:a05:620a:28ce:b0:93c:7040:bf7b with SMTP id af79cd13be357-94f0f3280f8mr729531985a.9.1797559105571;
        Thu, 17 Dec 2026 17:58:25 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f7bfsm555271985a.23.2026.12.17.17.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:58:25 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: bigeasy@linutronix.de
Cc: ulfh@kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	jbrunet@baylibre.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Date: Fri, 18 Dec 2026 09:58:17 +0800
Message-ID: <20261218015817.473074-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216095906.F5Gj0r-y@linutronix.de>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com> <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com> <20261213123222.218791-1-shanshanzhang711@gmail.com> <20261216095906.F5Gj0r-y@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_175827_206035_459867D0 
X-CRM114-Status: UNSURE (   9.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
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

Hi Sebastian,

> Would you mind merging the two irq handler as previously?

Yes, I've merged them locally and dropped both raw lock changes.

While doing that, I noticed a possible race in the existing driver.
The IRQ thread saves host->cmd before calling timer_delete_sync().
If the timeout callback is already running, it can complete the
request while the IRQ thread waits. The thread then goes on to use
the saved cmd pointer.

I changed both paths to take and clear host->cmd under irq_lock.
Only the one that gets the command handles it. I also arm the timer
before releasing irq_lock so a fast completion can't cancel the
timer before it's armed.

I'm planning to send the timeout fix first and the IRQ handler
merge as a second patch. Does that split make sense to you?

Thanks,
ShanShanZhang

