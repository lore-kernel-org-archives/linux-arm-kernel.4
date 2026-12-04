Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C3E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E1U+TE18;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Lkvwxzko;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMjEU9Xu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=; b=E1U+TE18Z2ezIb
	COsyno1ClSXnz/CTeliiMUk3077fTmmmliqvcOnIUpUVVxI1i+Rh9rlcrkJxx3uJf6Ud9Q3BrPp8R
	nM5QpN+nLkb/rWjqlKuD4qXwENsqokJFbcR1XuRGFkKT/1EBGhkPMTimKH0F1SBW8mX+sRnga/6TU
	otLlRMn4C8P7ghxqhDCkQK24u08J8S2JtEErJ51B0NduJ9o541gVG78wLvSjiSjyoNatE8RqfqNaZ
	xgNMgATPsqZ2pgAmW9qft8XXU1J9gvIgPfgeljbyUcRYzlXsSZdYl1zXlr4ofoOh/P6oduPJt71Bg
	zehhnUcHKZjNo+AuQxPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXb-0000000HXun-41Ls;
	Fri, 04 Dec 2026 10:29:23 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXV-0000000HXoF-4BvR
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 10:29:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=; b=Lkvwxzkoj/uFDxp4mv+9y2HAEV
	kqLLfSLLFPVhywV2d4SHePa39pzycbvIdohRifpQAS3jFaOUhQxNaQjYVSPyj0nMDYsEnYHY+nhBk
	gq07s7R6KVOyekuSejoWp1i4cz0v5W7z5wi2TRUxCn9v7n1g7u7lknRMmJc65J6gG8Di0YpkJqvPK
	gadKCE5VL6ofnc+qj0MdQF3ErhcZQKPdYsUVncK9aZ3byLIeU7h6oml5dLeoblFOVza4SXgjq5zO8
	QcS9sA/14ovW7oySJCIGTmshBYiTFKjRKoCyf337kpiRrEFOPZv44kVEnWmSvDsrY3pZDMACba8HI
	IUPWU6SA==;
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXS-0000000EGEP-3ZK7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:29:16 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-843cf077f10so1194723a34.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380153; x=1796984953; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
        b=gMjEU9XuQLEmcFPH9IESOSw2RmaLheEg+VL6b0ormpuCkzGM5u0PwuK7HqEJo4Bad9
         NPWvvNMurGmCL/4OQL756/tIWH0T5VtlPalZkCh3LJixziPFwRkv94l3ymS88sjwQys/
         i0Pb8zpKHvroewTIoTETW151ZwrtdMQOeI9cMqZhTf45wnCRyHEbtPn5Wjh/EbptGg3P
         3GSuoI10eeNaWutq85Q6CZaMiI0z2wDlxvdNkHNPLdj9qFLfqudDgcLc4tYYlSD039Xf
         GMEjPF+1LR8qWPD9bUZqMudKC2FPqmIe+Vxdk/Jb9VCxlxQ4SVUy+75OjDNAGYlGnE9+
         Pntw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380153; x=1796984953;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
        b=Ghs8tjO48r9CH3sa5q4h4eJlTLU/HVbuKZehXdm4L1Kugt0MeykBHqw/Mt2x7l1e19
         yD1Mpo5zRODcDfhJ7hG5FSSzcmhFeITlaXtKcDkw+alKVkeb2yxQxjHrvzeKDZR/rL0M
         9MMLgGy2UFGSAXa6yAUF5Yc0LNNjNjr9JXFF8KCSatjF91aVjOHiBQUGKZgthzs1X+vx
         r/iEub26/SJGYnllPcizTihqgz4uJii0xqnyn2jQrY7LkV4XsAgaZEV3kbjU7liTdVMk
         Kva9ZU+n9Pa1iuOlubT52xKxKtaW4lfzszhAwP/80f4vht0Qx3nkFssVzSuraglKxF4c
         aEzQ==
X-Forwarded-Encrypted: i=1; AL+hErHQVr1r9Sk40YgDWsi34V9UXij+TtXF06BncTIlCWGWZ+6OzpOOrYd0qfVRMVk5TYGyK6oqspahHImPLRDlbZFB@lists.infradead.org
X-Gm-Message-State: APuU4Z+0ALrcKZXVuRvgoocDLstQ9XYhQU30BXFvcaQZB0VaH37mHqFG
	V7ieqEZ2Y6tYN4+PRufDS6EMIE7OKrma/fQllzLSJFxY1IubGo+9P/H3
X-Gm-Gg: AZFdTZeoTXMcl4Ze21ESCHxRvl7kvyk8N1Dc9GWO+8GinEllFTX/gW8lR1yavZvOCXS
	egZeSlfE5nzTeWtoGytD3RxjXnWzBJ2tWVnjMeun5LpK/qBbCR9z2K5QosLA20gLrMl/ZAscyZw
	HEhJSnIsmWBlPcD/H3bhM3CqPHKaUsJWatMrnxQPx7a0YRc64PnDXSjUBa0QdwWaQjss4Qvd7ID
	uxvqj+vBB6Nf1EjLxugLAE+2fwQ398sAhg3DbSUTY1RKfe9fzb7nt6IyGBG6YdQgrYKfOpE0526
	Ih5SLxW011kzeXfx15Vnt3irT5fKuuuVrdtg/xSKLh5d31r9w+L2ap62jubn05upsrQrlGcZE1f
	CI1bjrSlBA08SYrxKVNKDUG17DVEUxyiLwgzGmcOs+W0ZJaqL82oTpJ9LPHMntWSNM9zu/hUTX4
	2JFHHzYgFWwklTVOm8GoL9kzmKWEKO+eiAq2kLt1sYhEk8fE2vttjbpAwWBwqOxXaViVRIbefIn
	dC8jKUfwfL32FvnqAtJjfkmYeyaSPGy/NDWscTS0fOReYtckapOgpd36gwNZ5I+PzVrpi7IJjnI
	u4P5CyYd0wWWQit8WicbdStwBIHoa5dVQy48dbDwCTC7DIcoHW2OTzpYZ/V1FyuQ1/m8qId9hID
	S9vGnkMs5KwMQTnSfnt2itDUbm/N4Q7AAN9EsBjriYDdcU/7iaogSEEqBwMokR1QbGPFKxcx0sC
	guiubPvDEODk7TOwbdBIrSPIWqRcP47yoTMfv3oeW/yBdm6AltD9JxHA==
X-Received: by 2002:a05:6830:a8b:b0:863:6af3:7c32 with SMTP id 46e09a7af769-863f89fb776mr1540834a34.29.1796380152723;
        Fri, 04 Dec 2026 02:29:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:50 -0700
Subject: [PATCH v10 05/11] serial: 8250: expose RX trigger controls for
 custom callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-5-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_102914_863733_908B9B50 
X-CRM114-Status: GOOD (  14.72  )
X-Spam-Score: 0.1 (/)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 73bc9e7ab703..d87e2b852c3c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3152,7 +3152,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0


