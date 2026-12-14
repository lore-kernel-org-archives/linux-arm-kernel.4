Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FA6606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YW4ficba;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ypiCu2yT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=25bovkDmPKe1OBEp9Wp5aNwxBuGXrAczQ90wUlhJMZo=; b=YW4ficbaH3KOSF
	hAZ4CrN6cZxgZ161TDxqS2n6ArMg0S5eITK0ic8bTQTh/7aEKZ2FshPvkkZMpYYqL6vrrkpS+V08F
	BD5O2ucTOb+ijXNgMPk5fAh0gksE3AabvU9iWmD9wPZpmDsEIf2YaIZvsw+METHURkGdtupiLQD45
	tw+B1QIGaElmNzRq86o4JTvPgbZpayS2LZetoRBpdOLEePbXquuGqNane2x1fOTj9K7/21gQr+3a3
	TCZk6b5+I7tSxSTRb5p7EIR0394B9X1QYXZEVXYptaw802702s1OPE+2jViiQxwSPOcmZkSURAaRO
	60Rw9URPtIwP9KHJ0pTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5YP-00000007XFX-28mf;
	Mon, 14 Dec 2026 12:53:21 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5YN-00000007XEu-0BJ3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:53:20 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c559930c761so450859766b.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 04:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252796; x=1797857596; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=25bovkDmPKe1OBEp9Wp5aNwxBuGXrAczQ90wUlhJMZo=;
        b=ypiCu2yTeA7ee95b5SG53qUqX2ksrn/LH+JkNTyWLGFgTs6oSkkldyAamK8RkkbYp7
         kL5lpJ6Yw9K4AvcoYCxBqYR6P7YK2yi3rb01B7/CXeEcdc8k1lKpVHlZNDDKm5zKAHaY
         jWQMm2hzYwhuuXuxhc9DbifhqW9NSsbW1nepkcAnVKYhqPHbLu4c/UzIlZJIHi5Uiwdo
         jWOy6HqPGbGV8T9kRaum7dJ5cD0hPhlXB/yjNj1wVAasEAUDG+sq3PkhLJxeKHFEaoqW
         R7HR319bWOLCeLBLdWlyoDFfixFXE43YvrqUoL0w/NBrjQFCP2WljqPBmCU04tmnsjL2
         1nKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252796; x=1797857596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=25bovkDmPKe1OBEp9Wp5aNwxBuGXrAczQ90wUlhJMZo=;
        b=x+Isteubv7zSVbs9A2dIxbZcRqUv8F29BJtLwAvMj3z4/qqq50B1iSIq096vVdt70/
         WWQdQts6OC80MzNjauRDAD7nJmqR643qjeYF+oquRvE8ReXXyHZeoBIrZNVHPn+rA0j8
         lIcR8YfhcIX5YqU/QELhygHWv1WnS1UfMLoG/RQHlSv54oo7MUy6nz9D73j7zhCDcBS9
         Q0twHWQokSvfEyDJLN1iaKwPyDnpLeR2dsTVvAiY2hA5EtFJd2YhRCiVkuZEfIPDboWO
         C7s0m79esxMK9QLsL2GbMCossNi4eHsTEl6hbJXJk+5GrUDws8s/1nNjKY2wRrocEnsu
         fFOQ==
X-Forwarded-Encrypted: i=1; AL+hErFT8eikLziNDi9wRBEiBKlE0BtoCvXM3jNo0t5lvEh4ck9Hf65jdP6zR+fmtlB7ldatbjDJw6eKhQwtjHKjCC/7@lists.infradead.org
X-Gm-Message-State: AB4q+uHqDMPbxSTscY94qbfznOE86BtHFsuueghDrb+eGbzJxinNMhZn
	P1SfnHGIL5Wulh7PhblurAxkBE+8W38sZLeJ0NYT+AmcB8TdYCHAqVuA
X-Gm-Gg: AZFdTZcEVk0k2nGot4Gk/y5xCt/ilTZjwzAUgDSr0WVhQW3AkPJ9DpZAfujPZTqOw7C
	reqqOieH6cgcQCiapgiRGu4ZrUzEX/j2JT0FF9uFyi3eXlc+/V9k3poW2OpnvRLj3SRK7veJ7Q5
	QWbfEYV1Gd/Lk0gdQLm8/qXlouAE175xUXvuri3Vn+tGJi6Vci0qwKja9rdAYEuU4h6AQfrEF4q
	0kK1QG6Tp691x4lbhe3A4R55QcqTqHLbjru+5ovTt4i5vDxsHXKFYLOqC9leCmiPMf1FhgE9gqv
	NDN4jDEhqtblFUdLycQo/j+JUznV0hsUyqHtLzBSc1iiEdXkPtXY0bwY6xNDTFH891/qfyxwWlk
	W3LJaKXvp753JoqC7xRDyMj7EAvVNLNHZLt86wOVQt133tNZ9dQDte7K9wAWt5kf+vR6btKgCgB
	Vz8IQIi9EL5oITdnsigeqqm2ov33Y1DlpLxsFwYDI+xtuQgZP8chrdAWDS8weFZtwIS2bSxO8vi
	4GQSUKPShU6exdwNwPKt9p2u7z1jkZHTiuijPZ2KrzrWvZpSk8iibc67AceAyf6jLhLr9FTqPFr
	FEj6RdkyUSCV9k7S45Eqaof7+zBQjN7Jb3EA/Z327yXjaKsvQgDj6hELEir21s37Xti5yjoYeA=
	=
X-Received: by 2002:a17:906:c114:b0:c55:908d:b598 with SMTP id a640c23a62f3a-c55f382641cmr515671466b.11.1797252796115;
        Mon, 14 Dec 2026 04:53:16 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe364sm173404766b.76.2026.12.14.04.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:53:15 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Mon, 14 Dec 2026 13:53:08 +0100
Message-ID: <20261214125309.3215135-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-prophetic-debonair-ladybug-5f5282@quoll>
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-2-wafgo01@gmail.com> <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com> <20261214-prophetic-debonair-ladybug-5f5282@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_045319_100748_FE437DB2 
X-CRM114-Status: UNSURE (   9.69  )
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

Hi Krzysztof,

On Mon, Dec 14, 2026 at 11:37:31AM +0100, Krzysztof Kozlowski wrote:
> Sorry, but commit is obviously wrong, so care to provide some details
> why do you think otherwise?
> Since when SoC part of a board compatibles is an enum?

Yes, you're right. I took it from the v3 review and didn't notice that
it allows wrong pairs like bcm947622 + bcm6755. That's also why the
commit msg doesn't explain it.

v5 goes back to an own "BCM6755 based boards" entry with
const brcm,bcm6755, the BCM47622 entry stays as it is.

Wadim

