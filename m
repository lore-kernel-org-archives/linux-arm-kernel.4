Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EA9606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 09:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hOM64Dyt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bhHv8qz7uJroSLSnuYLOtPF5SBHU8aUTLguBfj1qQvE=; b=hOM64DytWFk2R6
	bkAMhq53XCOBINCKlymkH+8aYkP8gurybFHX966b2KRQCv/6Ty0ZVvxM0166bGK6AUuSPlCKmao2B
	Wcqd2gmILJNi7y4/kHmxUT0jzgImQ9xzaQ6+TtUFyHbpw5rvkmJgwnuHcSKGR344zEM6ZcdI3GvI4
	LdJOWojfzQHzJDRKIqhtISqFG16rE6hceTH5I/pfuJKTKgJqwGFYfNOFbQUdgf+VSKtUqM7vn7/dt
	zLa/adRvaVx6Z2B5J/xhETMIzFNJeBIVW6iP2InjZm4nG4aFPmRdIAHysSQIwuHr3ECP9N3iqpMns
	n+D2+BpveNQxgEShg32g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqlM-00000004VJL-3BRB;
	Sat, 19 Dec 2026 09:30:00 +0000
Received: from mail-wm1-f51.google.com ([209.85.128.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqlJ-00000004VHQ-3aEM
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 09:29:59 +0000
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so27502855e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 01:29:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672595; x=1798277395;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhHv8qz7uJroSLSnuYLOtPF5SBHU8aUTLguBfj1qQvE=;
        b=WE0xPsHHtKKTo4x5+xFAjhxEVBRc056Y4aQaJFwBOvSk/4h0lzbsQq3PYgjWjO4VzU
         219QyJ0dV7qDZLkExSEWotQpqHVkPn2w/JV0WQugwKkOxaZbMazbco+N8qYSE9RqDc0/
         18pxQqtiSZ7FXsWsz8YJxjvxi034TVa0hVRUMpdiiwMfT3A1Sg6rB97ldnWEvFDHUvaO
         unYlCpbcq3FMek0Vtb+NxOEUw9937c+ahUr08CVopgcxxVK4NsQ3/la+xXbTMCs2pnrN
         5KUKtOwNBTfxtJwt9YG/09SEP6OQc6JYCS/4Xkg9ju+Oklt71JqiunQchcm+PT4g+N+3
         0XTg==
X-Forwarded-Encrypted: i=1; AL+hErETXa6obpX5c7O+mv6moblC/coNgEXqrJm+nPPO2n8bMEQsvsARyeTgo/P2sLkMgv/mOH6ZFZBEkU55vhHVSYvT@lists.infradead.org
X-Gm-Message-State: AB4q+uHSkycY48iesQBFKboSGtlf0DoPpvjbqR1YdUPR/bQITAorRE2D
	MElYlhpwxxfGGRi8bqZ9JTttItpVwyNvZF6N/pJG0YMYzGOtk/SaH7gv
X-Gm-Gg: AZFdTZe/r5j26U+c3U5iVwN8NDLEjLYe/M2HANFegcgtdVkvUpx3xXA9OYUCgD06REk
	8j9rPBIaAb4nScgoVz4mH8iUzDEgJYGsU3HXSZ/LauH3GIkmJImNRTOkDUiCOeVFjLNOkDiw3Om
	7/OmG2tVRawBqzKI3GjPwm8NXeKVPNpHT+TRHVEsW1w2pVicZlTIQRLAufQpe0S3m3G3cjeXE7e
	2iTU6kREN+cvrNeE57LRkHdoJUnU1226K35NDV4bnu1kwrLStfFNETkZytrdg0QdGoqiTwP8mO/
	xMllYRAv7nmrUr4/njqfBZUE379J9arNFZuXLrhjYm+qSqixc9nqpdcvdMyA8gj+JudwWTD02ny
	jMQdvtTNYqveglRgE2PzuNW8dD+pZZIbiQQ2ZPFKZegC1TUflX6wJUqn6hChIPCZhE6CgP26DDy
	MGBTAejA+28+yDNrb2OjP1WJnYdfwmucs7C3Om23PzSjpLifgE4dDzUnMw5eJVBWJBSqkXQjO0x
	hfq8fQc8C+KYGLzmHT/pRQC+yHYTnARx6h5k2w9WOU6c7XBpHpE+ERr1Vh+JYOlAe5VmSmsRwdf
	dSY4WVjNnsMxLQTBNpNeKyHg5qLomSiQivatpkb3afYT9RzlqaAIUbWWynYqSKSMn36SM/XTPqU
	J8P6HvkZdRUuP92T6HmkqLb+nCF861YqxR51uB0Qq44GPfA==
X-Received: by 2002:a05:600c:c173:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bdb28ce614mr13374545e9.25.1797672594582;
        Sat, 19 Dec 2026 01:29:54 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm48135655e9.4.2026.12.19.01.29.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:29:53 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v3 01/11] clk: meson: g12a: fix hdmi_pll_dco fractional width
Date: Sat, 19 Dec 2026 09:29:50 +0000
Message-ID: <20261219092950.916116-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217-aml_pll_clock-v3-1-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr> <20261217-aml_pll_clock-v3-1-a4a73d5a8d9a@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_012957_940386_725F2F6B 
X-CRM114-Status: UNSURE (   7.00  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

On 17/12/26 19:23, Ronald Claveau wrote:
> Fix the fractional parameter width of g12a_hdmi_pll_dco to 17 bits.

Tested on a Khadas VIM3 (G12B), HDMI at 1920x1080@60 (pixel clock
154.190 MHz).

Without this patch (Armbian 6.18.65 kernel), clk_summary shows
hdmi_pll_dco at 3095599732 Hz and cts_encp at 154779987 Hz, but the
clock measurer reads encp at 154.19 MHz. With this patch, clk_summary
shows hdmi_pll_dco at 3083799866 Hz and cts_encp at 154189994 Hz,
which matches the mode and the measurer.

Tested-by: Lucas Tanure <tanure@linux.com>

Thanks,
Lucas

