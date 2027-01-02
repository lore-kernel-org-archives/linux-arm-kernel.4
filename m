Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EC4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 06:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WSKIYIrL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GsvrN2LC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AT5vvljftcS5Rx/nMJgFkB3FxLSCt+BX5Ln3jw+Uqc4=; b=WSKIYIrL6GETW0nlMzjKp9doar
	3hqbOllBVcr00Cy0jcRuCp1DZREhpAs42/amo/BzYxJxKg0MFbMd6m8a5NznAcQyKaND9XzAn8zfV
	GJvOMTzDRf31yBuPm6+ivjUXcKn+G4zZvRH0fSmSjfHzI7KxTybTNLhxd8SXEKAxuzs6r6akeFzSM
	wNCoymFhu8tENPjHWMS5J8IXEr/59wOkPsySGhZw7BcUL7lRFSZhGwSANEa/BKW75I4oJld5jkF4j
	QJU6eiaTxEopDthPMs9XkU8jNXQD4XD82eaAUubeTAzqWV9ngfU/iUohas3EyOQrYSZ/iQ89eTvM9
	uhzg/QYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsqG-00000002BSv-170R;
	Sat, 02 Jan 2027 06:43:52 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsqD-00000002BSZ-0NVy
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 06:43:50 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1e1a25c75d3so2767945c88.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 22:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798872228; x=1799477028; darn=lists.infradead.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AT5vvljftcS5Rx/nMJgFkB3FxLSCt+BX5Ln3jw+Uqc4=;
        b=GsvrN2LCtZgqpgeG8MZxeS7cOWiGNR5tCROyZVpX0KEqsbYUoKOs4Q97pjlg17LSZa
         /F5yrBjb/V9WTPNFap+LDioQhRHK7THACJzvQs6g9bgGrkbaFVRQMdXHABQQxq+qjYUV
         N/F/s0aR4d9c0xKQJdZyjzxql8Cp6gm0svVRAF4MfZ8S0hXYtuW0nTRB1rusyNnZnZrl
         xjfp8DhFlvmMhYo1QMrF9O+6OjdT9ULnJ+Ndt6gms9AwQeYk1ivJUon0xDrFzQxBxeR6
         PZDDWETkqvodSV8FynCOllbOvx34fzAmGE1l/49vK9M6+mfhGvW7d8CQnXp3A2SKH7lX
         qGgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798872228; x=1799477028;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AT5vvljftcS5Rx/nMJgFkB3FxLSCt+BX5Ln3jw+Uqc4=;
        b=mqKPRuyo4C1+QmzJzcC9wtoPocFFesh74n1zDyaGi6snRffwRY7xEgphvV0y6Zsfc/
         b6s11BfdSBakOR/jYaRh57dG+sxMerHiw9eWevht0Rduut7CwPv11TJ7kK9zsvpoMgin
         KC2WqBD0UzRv/ATQfk4c7t59WPDhAYV8VOp0dDIUOUEooHetjcUpQSR0a/L2+nDfLDgS
         sR4p683AI05ZC8+Kk8xSX5djuHu0cfecf40AXJ5CcoWAN8hyCTEQa3eM061kw+UKJYzs
         T6udd3l/9ad/zx0dtt2RKHrRhAYq3fzBjT31Ap44jQ0rlICrtM1DeCmq0bsceG3K/O2O
         o/Xw==
X-Forwarded-Encrypted: i=1; AL+hErGZuqmFBaNIzPL/oE4CozvxQw+o/XBSfMM0X5lhKPlert1lK06ZNOB73BuvSqhv5AOX/NqH+Jcb0r8yIyqQoQXW@lists.infradead.org
X-Gm-Message-State: AB4q+uFfsoNGFcVLBvSzkFpfG48Qa+tWX+flbY1nbiunakel+MrzIg+U
	8rxzwFNmpd3kst2QDkYjA62eetOAiyPyrItVC8sCkTPAGiq0ILbaAvNe+rjcVA==
X-Gm-Gg: AZFdTZfWGy3kUlUCGkzimevKaCQK/2As+94rW7sXHjIBvT28u4m2sDODrHbpFkCrb9W
	YS2B1c93rN3gFe86FAT5jtmPq3yiZVxpT/ncErsoOjR7378O5Ak6Iz8TjsS2ZTbQBwaefP3K/HF
	leU6x39AdguCVJtCp2k09dNHktDPZj4Pa101LkccpkQ+dqSV6mD/1t9MPgGGj/OK6i9wLbZDok0
	Xct529Q/WITqT54FN1cLIeE2woaqDv6FEVD4P5d8sjeQVqKO677hb7h2aCudaAOpgxFOK1wXj5F
	6pIbx7xI62q4ViPrI3qQ1sLtOjNdgL7O6THepVi4PdHNul1UMS7iKp1idcc2NJ3hylnNhCdg0kl
	B7j+sj56JhB4efjYUKRLjAWC9F+37Gs6vGLKvLV4cRzlkeQZYlmHQ0hF5UH5JBq98OcBBT5BvPU
	cxQ7GMowLDqNQqKbu1BHfCaF6opBgnq93alIB7ggw4vtIEwo4o6BhKl67YfpebZD8qA6S0BabUq
	7lM0ONXxy/TEPssGXx5VVFO6yGNm9+Fr1hKFixZLf/C8qxSNGndiPjqZn3a5SJtxPepL/K0/5vn
	/AtJw36Pwi8u38nb+sjQhiBakIbTqmDhujCYzeboho6sR9Jw2xpea+6BnJWnaBtzLlhFmiiffIL
	GE6LJeSks4GKkcIc=
X-Received: by 2002:a05:7023:c9e2:20b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1c9b6883eedmr32898374c88.10.1798872227673;
        Fri, 01 Jan 2027 22:43:47 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:f140:d6db:d93e:6d3c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm120109449c88.13.2027.01.01.22.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:43:47 -0800 (PST)
Date: Fri, 01 Jan 2027 22:43:46 -0800
Message-ID: <11166a6e7d5d467ee18b92a08179dc6d@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>
Subject: Re: [PATCH v3 0/2] Input: stmpe-keypad - fix out-of-bounds keymap accesses
In-Reply-To: <20270101-stmpe-keypad-keymap-v3-0-62ca78e3e65d@gmail.com>
References: <20270101-stmpe-keypad-keymap-v3-0-62ca78e3e65d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_224349_222051_5144E9D8 
X-CRM114-Status: GOOD (  13.51  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maoyi,

On Fri, Jan 01, 2027 at 02:09:23PM +0800, Maoyi Xie wrote:
> The keymap of this driver has room for 8 rows, but STMPE2401 and
> STMPE2403 support 12. Patch 1 sizes the keymap for 12 rows and rejects
> a matrix larger than the chip supports. The code of patch 2 is
> unchanged from v1. With patch 1 it ignores only rows 12 to 14.

Applied both patches to next, thank you.

While looking at this, I noticed a related pre-existing bug in how the
driver indexes the keymap. matrix_keypad_build_keymap() uses
get_count_order(cols) for the row shift, but
stmpe_keypad_fill_used_pins() and stmpe_keypad_irq() hardcode
STMPE_KEYPAD_ROW_SHIFT (3). If a device tree specifies 4 or fewer
columns, the keymap is populated at a smaller stride than the driver
reads.

Could you please send a follow-up patch to use get_count_order(cols)
instead of the hardcoded row shift, and validate row and col against the
configured matrix dimensions in stmpe_keypad_irq()? That would also keep
STMPE1601 from emitting bogus MSC_SCAN events for rows 8 to 11.

Thanks.

-- 
Dmitry

